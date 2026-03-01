package com.carrental.common.utils;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.concurrent.atomic.AtomicInteger;

/**
 * 订单编号生成工具
 * 格式：CR + yyyyMMddHHmm + 3位序号，例如 CR2024010112340001
 */
public class OrderNoUtils {

    private static final AtomicInteger SEQ = new AtomicInteger(1);
    private static final DateTimeFormatter FMT = DateTimeFormatter.ofPattern("yyyyMMddHHmm");

    public static String generate() {
        int seq = SEQ.getAndIncrement();
        if (seq > 999) SEQ.set(1);
        return "CR" + LocalDateTime.now().format(FMT) + String.format("%03d", seq);
    }
}