package com.rafeeq.almuslim;

import android.app.*;
import android.appwidget.*;
import android.content.*;
import android.os.SystemClock;
import android.widget.RemoteViews;
import java.text.SimpleDateFormat;
import java.util.*;
import org.json.*;

public class PrayerWidgetProvider extends AppWidgetProvider {
    static final String TICK = "com.rafeeq.almuslim.WIDGET_TICK";
    static final String COLOR = "com.rafeeq.almuslim.WIDGET_COLOR";
    static final String ALPHA = "com.rafeeq.almuslim.WIDGET_ALPHA";
    static final String[] NAMES = {"الفجر", "الظهر", "العصر", "المغرب", "العشاء"};
    static final String[] COLORS = {"تلقائي", "أبيض", "أسود", "أزرق", "غروب", "أخضر"};
    static final String[] BG = {"", "white", "black", "blue", "sunset", "green"};
    static final int[] ALPHAS = {225, 180, 255};
    static final int[] IDX = {0, 2, 3, 4, 5};

    static int id(Context c, String name, String type) {
        return c.getResources().getIdentifier(name, type, c.getPackageName());
    }

    static SharedPreferences prefs(Context c) {
        return c.getSharedPreferences("alarms", 0);
    }

    static PendingIntent tap(Context c, String action) {
        Intent i = new Intent(c, PrayerWidgetProvider.class).setAction(action);
        return PendingIntent.getBroadcast(c, 0, i, 0x0c000000);
    }

    public static void refreshAll(Context c) {
        AppWidgetManager m = AppWidgetManager.getInstance(c);
        int[] ids = m.getAppWidgetIds(new ComponentName(c, PrayerWidgetProvider.class));
        if (ids.length == 0) return;
        m.updateAppWidget(ids, build(c));
    }

    static RemoteViews build(Context c) {
        RemoteViews v = new RemoteViews(c.getPackageName(), id(c, "widget_prayer", "layout"));
        SharedPreferences sp = prefs(c);
        JSONObject d;
        try { d = new JSONObject(sp.getString("w", "{}")); } catch (Exception e) { d = new JSONObject(); }
        long now = System.currentTimeMillis();

        // prayer times of the coming weeks, sent by the app
        ArrayList<long[]> list = new ArrayList<long[]>(); // {time, prayer 0..4}
        long sunrise = 0;
        JSONArray days = d.optJSONArray("p");
        for (int k = 0; days != null && k < days.length(); k++) {
            JSONArray t = days.optJSONArray(k);
            for (int j = 0; j < 5; j++) list.add(new long[] {t.optLong(IDX[j]), j});
        }
        int next = -1;
        for (int k = 0; k < list.size(); k++) if (list.get(k)[0] > now) { next = k; break; }
        boolean ok = next > 0;
        int cur = ok ? (int) list.get(next - 1)[1] : 1;
        JSONArray today = null;
        if (ok) {
            today = days.optJSONArray((next - 1) / 5);
            sunrise = today.optLong(1);
        }

        int color = sp.getInt("wc", 0);
        String bg = BG[color];
        if (color == 0) {
            if (!ok) bg = "white";
            else if (cur == 0) bg = now < sunrise ? "blue" : "white";
            else bg = new String[] {"", "white", "blue", "sunset", "black"}[cur];
        }
        boolean dark = bg.equals("black") || bg.equals("sunset") || bg.equals("green");
        int ink = dark ? 0xFFFFFFFF : 0xFF121214;
        v.setImageViewResource(id(c, "wg_bg", "id"), id(c, "wg_bg_" + bg, "drawable"));
        v.setInt(id(c, "wg_bg", "id"), "setImageAlpha", ALPHAS[sp.getInt("wa", 0)]);
        v.setInt(id(c, "wg_strip", "id"), "setBackgroundResource", id(c, dark ? "wg_strip_d" : "wg_strip_l", "drawable"));
        for (String n : new String[] {"wg_title", "wg_time", "wg_next", "wg_left", "wg_foot", "widget_num1"})
            v.setTextColor(id(c, n, "id"), ink);
        v.setInt(id(c, "wg_color", "id"), "setColorFilter", ink);
        v.setInt(id(c, "wg_alpha", "id"), "setColorFilter", ink);

        SimpleDateFormat f = new SimpleDateFormat("h:mm a", new Locale("ar"));
        String tz = d.optString("tz");
        if (tz.length() > 0) f.setTimeZone(TimeZone.getTimeZone(tz));

        for (int j = 0; j < 5; j++) {
            boolean sel = ok && j == cur;
            v.setInt(id(c, "wg_c" + j, "id"), "setBackgroundResource",
                    sel ? id(c, dark ? "wg_sel_d" : "wg_sel_l", "drawable") : 0);
            v.setInt(id(c, "wg_i" + j, "id"), "setColorFilter", ink);
            v.setTextColor(id(c, "wg_n" + j, "id"), ink);
            v.setTextColor(id(c, "wg_t" + j, "id"), ink);
            if (today != null) {
                String s = f.format(new Date(today.optLong(IDX[j])));
                v.setTextViewText(id(c, "wg_t" + j, "id"), s.substring(0, s.indexOf(' ') > 0 ? s.indexOf(' ') : s.length()));
            }
        }

        int left = id(c, "wg_left", "id");
        if (ok) {
            long[] p = list.get(next - 1), n = list.get(next);
            boolean adhan = now - p[0] < 10 * 60000;
            v.setTextViewText(id(c, "wg_title", "id"), "صلاة " + NAMES[cur]);
            v.setTextViewText(id(c, "wg_time", "id"), f.format(new Date(p[0])));
            String nx = NAMES[(int) n[1]] + " " + f.format(new Date(n[0]));
            v.setTextViewText(id(c, "wg_next", "id"),
                    adhan ? "حان الآن موعد أذان " + NAMES[cur] : "الأذان القادم: " + nx);
            v.setChronometer(left, SystemClock.elapsedRealtime() + n[0] - now,
                    adhan ? "القادم: " + nx + " - باقي %s" : "باقي %s", true);
            v.setBoolean(left, "setCountDown", true);
            schedule(c, adhan ? p[0] + 10 * 60000 : n[0] + 1000);
        }

        String done = d.optString("dd").equals(new SimpleDateFormat("EEE MMM dd yyyy", Locale.US).format(new Date()))
                ? d.optString("d", "٠/٥") : "٠/٥";
        v.setTextViewText(id(c, "widget_num1", "id"), d.optString("s", "٠"));
        v.setTextViewText(id(c, "wg_foot", "id"), "صلوات اليوم " + done + "  •  أفضل سلسلة " + d.optString("b", "٠")
                + "  •  اللون: " + COLORS[color]);
        int flame = id(c, "wg_flame_" + d.optString("t", "fr"), "drawable");
        if (flame != 0) v.setImageViewResource(id(c, "widget_flame", "id"), flame);

        Intent open = new Intent(c, MainActivity.class).addFlags(0x10000000);
        v.setOnClickPendingIntent(id(c, "widget_root", "id"), PendingIntent.getActivity(c, 0, open, 0x0c000000));
        v.setOnClickPendingIntent(id(c, "wg_color", "id"), tap(c, COLOR));
        v.setOnClickPendingIntent(id(c, "wg_alpha", "id"), tap(c, ALPHA));
        return v;
    }

    static void schedule(Context c, long at) {
        AlarmManager a = (AlarmManager) c.getSystemService(Context.ALARM_SERVICE);
        try { a.setExactAndAllowWhileIdle(AlarmManager.RTC, at, tap(c, TICK)); }
        catch (SecurityException e) { a.set(AlarmManager.RTC, at, tap(c, TICK)); }
    }

    @Override public void onUpdate(Context c, AppWidgetManager m, int[] ids) {
        refreshAll(c);
    }

    @Override public void onReceive(Context c, Intent i) {
        super.onReceive(c, i);
        String a = i.getAction();
        SharedPreferences sp = prefs(c);
        if (COLOR.equals(a)) sp.edit().putInt("wc", (sp.getInt("wc", 0) + 1) % COLORS.length).apply();
        else if (ALPHA.equals(a)) sp.edit().putInt("wa", (sp.getInt("wa", 0) + 1) % ALPHAS.length).apply();
        else if (!TICK.equals(a)) return;
        refreshAll(c);
    }
}
