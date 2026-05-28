package org.example.util;

import java.util.regex.Pattern;

/**
 * XSS 防护工具类
 * 过滤所有有风险的字符和脚本
 */
public class XSSFilter {
    
    // 预编译正则表达式，提高性能
    private static final Pattern SCRIPT_PATTERN = Pattern.compile("(?i)<script.*?>.*?</script>");
    private static final Pattern JAVASCRIPT_PATTERN = Pattern.compile("(?i)javascript:");
    private static final Pattern EVENT_HANDLER_PATTERN = Pattern.compile("(?i)on\\w+=");
    private static final Pattern EVAL_PATTERN = Pattern.compile("(?i)eval\\(");
    private static final Pattern EXPRESSION_PATTERN = Pattern.compile("(?i)expression\\(");
    private static final Pattern URL_ENCODED_SCRIPT = Pattern.compile("(?i)%3cscript|%3c/script");
    
    /**
     * 清理字符串，防止 XSS 攻击
     * @param input 原始输入
     * @return 清理后的字符串
     */
    public static String clean(String input) {
        if (input == null || input.isEmpty()) {
            return input;
        }
        
        // 第一步：移除 URL 编码的脚本标签
        input = URL_ENCODED_SCRIPT.matcher(input).replaceAll("");
        
        // 第二步：移除 <script> 标签及其内容
        input = SCRIPT_PATTERN.matcher(input).replaceAll("");
        
        // 第三步：移除 javascript: 协议
        input = JAVASCRIPT_PATTERN.matcher(input).replaceAll("");
        
        // 第四步：移除事件处理器（如 onclick=, onmouseover= 等）
        input = EVENT_HANDLER_PATTERN.matcher(input).replaceAll("");
        
        // 第五步：移除 eval() 函数
        input = EVAL_PATTERN.matcher(input).replaceAll("");
        
        // 第六步：移除 expression() CSS 表达式
        input = EXPRESSION_PATTERN.matcher(input).replaceAll("");
        
        // 第七步：转义 HTML 特殊字符
        input = input.replace("&", "&amp;");
        input = input.replace("<", "&lt;");
        input = input.replace(">", "&gt;");
        input = input.replace("\"", "&quot;");
        input = input.replace("'", "&#x27;");
        input = input.replace("/", "&#x2F;");
        
        // 第八步：移除空字节（可能用于绕过过滤）
        input = input.replace("\0", "");
        
        return input.trim();
    }
    
    /**
     * 清理数组中的所有字符串
     */
    public static String[] cleanArray(String[] inputs) {
        if (inputs == null) {
            return null;
        }
        
        String[] cleaned = new String[inputs.length];
        for (int i = 0; i < inputs.length; i++) {
            cleaned[i] = clean(inputs[i]);
        }
        return cleaned;
    }
}
