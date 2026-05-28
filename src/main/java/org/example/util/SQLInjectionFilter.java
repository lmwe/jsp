package org.example.util;

import java.util.regex.Pattern;

/**
 * SQL 注入防护工具类
 */
public class SQLInjectionFilter {
    
    // SQL 注入常见关键字模式
    private static final Pattern[] SQL_PATTERNS = {
        Pattern.compile("(?i)\\b(union|select|insert|update|delete|drop|alter|create|truncate)\\b"),
        Pattern.compile("(?i)\\b(exec|execute|xp_|sp_)\\b"),
        Pattern.compile("(?i)\\b(or|and)\\b\\s+['\"]?\\d+['\"]?\\s*=\\s*['\"]?\\d+"),
        Pattern.compile("(?i)'\\s*(or|and)\\s*'"),
        Pattern.compile("(?i);\\s*(drop|alter|truncate|delete)"),
        Pattern.compile("(?i)--\\s*$"),  // SQL 注释
        Pattern.compile("(?i)/\\*.*\\*/")  // 块注释
    };
    
    /**
     * 检查字符串是否包含 SQL 注入风险
     * @param input 待检查的字符串
     * @return true 如果存在风险，false 如果安全
     */
    public static boolean containsSQLInjection(String input) {
        if (input == null || input.isEmpty()) {
            return false;
        }
        
        for (Pattern pattern : SQL_PATTERNS) {
            if (pattern.matcher(input).find()) {
                return true;
            }
        }
        
        return false;
    }
    
    /**
     * 清理字符串，移除 SQL 注入风险字符
     * @param input 原始输入
     * @return 清理后的字符串
     */
    public static String clean(String input) {
        if (input == null || input.isEmpty()) {
            return input;
        }
        
        // 移除分号（防止多语句执行）
        input = input.replace(";", "");
        
        // 移除 SQL 注释
        input = input.replace("--", "");
        input = input.replace("/*", "");
        input = input.replace("*/", "");
        
        // 移除单引号和双引号（防止字符串闭合）
        input = input.replace("'", "''");  // SQL 中转义单引号的方式
        
        return input.trim();
    }
}
