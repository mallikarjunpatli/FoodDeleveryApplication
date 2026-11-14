package com.tap.service;

import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLEncoder;

public class SmsService {

    private static final String API_KEY =
            "XwkSMTrk1XowO4ayQafQsy8MLi6naF1f69eaGWinBWGUQTflBMwiS4YzJtWE";  // 🔐 keep safe

    public static void send(String phone, String message) {

        try {
            String data =
                    "route=transactional" +
                    "&language=english" +
                    "&message=" + URLEncoder.encode(message, "UTF-8") +
                    "&numbers=" + phone;

            URL url = new URL("https://www.fast2sms.com/dev/bulkV2");
            HttpURLConnection conn = (HttpURLConnection) url.openConnection();

            conn.setRequestMethod("POST");
            conn.setDoOutput(true);

            // Timeouts
            conn.setConnectTimeout(5000);
            conn.setReadTimeout(5000);

            // Headers
            conn.setRequestProperty("authorization", API_KEY);
            conn.setRequestProperty("Content-Type", "application/x-www-form-urlencoded");
            conn.setRequestProperty("Cache-Control", "no-cache");

            OutputStream os = conn.getOutputStream();
            os.write(data.getBytes("UTF-8"));
            os.flush();
            os.close();

            int responseCode = conn.getResponseCode();

            if (responseCode == 200) {
                System.out.println("📱 SMS SENT SUCCESSFULLY");
                System.out.println("To: " + phone);
            } else {
                System.out.println("❌ SMS FAILED | Code: " + responseCode);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
