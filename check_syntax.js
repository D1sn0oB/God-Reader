const fs = require('fs');
const path = require('path');

const filePath = path.join(__dirname, 'reader.html');
const content = fs.readFileSync(filePath, 'utf-8');

// 提取script标签中的内容
const scriptRegex = /<script[^>]*>([\s\S]*?)<\/script>/gi;
let match;
let scriptIndex = 0;
const errors = [];

while ((match = scriptRegex.exec(content)) !== null) {
    scriptIndex++;
    const scriptContent = match[1];
    
    // 跳过defer和async脚本
    if (match[0].includes('defer') || match[0].includes('async')) {
        continue;
    }
    
    // 检查括号匹配
    let openBraces = 0;
    let openParens = 0;
    let openBrackets = 0;
    let inString = false;
    let inComment = false;
    let inTemplate = false;
    let escapeNext = false;
    
    for (let i = 0; i < scriptContent.length; i++) {
        const char = scriptContent[i];
        const nextChar = scriptContent[i + 1];
        const prevChar = scriptContent[i - 1];
        
        if (escapeNext) {
            escapeNext = false;
            continue;
        }
        
        if (char === '\\') {
            escapeNext = true;
            continue;
        }
        
        if (inComment) {
            if (char === '*' && nextChar === '/') {
                inComment = false;
                i++;
            }
            continue;
        }
        
        if (char === '/' && nextChar === '*') {
            inComment = true;
            i++;
            continue;
        }
        
        if (inString) {
            if (char === '"') {
                inString = false;
            }
            continue;
        }
        
        if (inTemplate) {
            if (char === '`' && prevChar !== '\\') {
                inTemplate = false;
            }
            continue;
        }
        
        if (char === '"') {
            inString = true;
            continue;
        }
        
        if (char === '`') {
            inTemplate = true;
            continue;
        }
        
        if (char === '{') openBraces++;
        if (char === '}') openBraces--;
        if (char === '(') openParens++;
        if (char === ')') openParens--;
        if (char === '[') openBrackets++;
        if (char === ']') openBrackets--;
        
        if (openBraces < 0) {
            errors.push(`Script ${scriptIndex}: Extra closing brace } at position ${i}`);
            openBraces = 0;
        }
        if (openParens < 0) {
            errors.push(`Script ${scriptIndex}: Extra closing parenthesis ) at position ${i}`);
            openParens = 0;
        }
        if (openBrackets < 0) {
            errors.push(`Script ${scriptIndex}: Extra closing bracket ] at position ${i}`);
            openBrackets = 0;
        }
    }
    
    if (openBraces !== 0) {
        errors.push(`Script ${scriptIndex}: Unmatched braces: ${openBraces > 0 ? 'missing ' + openBraces + ' closing }' : 'extra ' + Math.abs(openBraces) + ' closing }'}`);
    }
    if (openParens !== 0) {
        errors.push(`Script ${scriptIndex}: Unmatched parentheses: ${openParens > 0 ? 'missing ' + openParens + ' closing )' : 'extra ' + Math.abs(openParens) + ' closing )'}`);
    }
    if (openBrackets !== 0) {
        errors.push(`Script ${scriptIndex}: Unmatched brackets: ${openBrackets > 0 ? 'missing ' + openBrackets + ' closing ]' : 'extra ' + Math.abs(openBrackets) + ' closing ]'}`);
    }
}

if (errors.length > 0) {
    console.log('Found errors:');
    errors.forEach(error => console.log('  - ' + error));
} else {
    console.log('No syntax errors found');
}
