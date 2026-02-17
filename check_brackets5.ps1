$content = Get-Content "reader.html" -Raw

$openBraces = 0
$openParens = 0
$openBrackets = 0
$inScript = $false
$inComment = $false
$inString = $false
$inTemplate = $false
$escapeNext = $false
$lineNum = 0

$lines = $content -split "`r?`n"

foreach ($line in $lines) {
    $lineNum++
    
    if ($line -match '<script[^>]*>') {
        $inScript = $true
        continue
    }
    
    if ($line -match '</script>') {
        $inScript = $false
        continue
    }
    
    if (-not $inScript) { continue }
    
    for ($i = 0; $i -lt $line.Length; $i++) {
        $char = $line[$i]
        $nextChar = if ($i + 1 -lt $line.Length) { $line[$i + 1] } else { '' }
        $prevChar = if ($i - 1 -ge 0) { $line[$i - 1] } else { '' }
        
        if ($escapeNext) {
            $escapeNext = $false
            continue
        }
        
        if ($char -eq '\') {
            $escapeNext = $true
            continue
        }
        
        if ($inComment) {
            if ($char -eq '*' -and $nextChar -eq '/') {
                $inComment = $false
                $i++
            }
            continue
        }
        
        if ($char -eq '/' -and $nextChar -eq '*') {
            $inComment = $true
            $i++
            continue
        }
        
        if ($inString) {
            if ($char -eq '"') {
                $inString = $false
            }
            continue
        }
        
        if ($inTemplate) {
            if ($char -eq '`' -and $prevChar -ne '\') {
                $inTemplate = $false
            }
            continue
        }
        
        if ($char -eq '"') {
            $inString = $true
            continue
        }
        
        if ($char -eq '`') {
            $inTemplate = $true
            continue
        }
        
        if ($char -eq '{') { $openBraces++ }
        if ($char -eq '}') { $openBraces-- }
        if ($char -eq '(') { $openParens++ }
        if ($char -eq ')') { $openParens-- }
        if ($char -eq '[') { $openBrackets++ }
        if ($char -eq ']') { $openBrackets-- }
        
        if ($openBraces -lt 0) {
            Write-Host "Line ${lineNum}: Extra closing brace }"
            Write-Host "  Line content: $line"
            $openBraces = 0
        }
        if ($openParens -lt 0) {
            Write-Host "Line ${lineNum}: Extra closing parenthesis )"
            Write-Host "  Line content: $line"
            $openParens = 0
        }
        if ($openBrackets -lt 0) {
            Write-Host "Line ${lineNum}: Extra closing bracket ]"
            Write-Host "  Line content: $line"
            $openBrackets = 0
        }
    }
}

Write-Host "Final counts:"
Write-Host "  Open braces: $openBraces"
Write-Host "  Open parentheses: $openParens"
Write-Host "  Open brackets: $openBrackets"

if ($openBraces -ne 0 -or $openParens -ne 0 -or $openBrackets -ne 0) {
    Write-Host "Found unmatched brackets!"
    
    if ($openBraces -gt 0) {
        Write-Host "  Missing $openBraces closing brace(s) }"
    } elseif ($openBraces -lt 0) {
        Write-Host "  Extra $(-$openBraces) closing brace(s) }"
    }
    
    if ($openParens -gt 0) {
        Write-Host "  Missing $openParens closing parenthesis(s) )"
    } elseif ($openParens -lt 0) {
        Write-Host "  Extra $(-$openParens) closing parenthesis(s) )"
    }
    
    if ($openBrackets -gt 0) {
        Write-Host "  Missing $openBrackets closing bracket(s) ]"
    } elseif ($openBrackets -lt 0) {
        Write-Host "  Extra $(-$openBrackets) closing bracket(s) ]"
    }
} else {
    Write-Host "All brackets matched!"
}
