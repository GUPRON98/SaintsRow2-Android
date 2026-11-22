package com.thq.saintsrow2;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.SharedPreferences;
import android.content.pm.ActivityInfo;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.LinearGradient;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.Typeface;
import android.os.Build;
import android.os.Bundle;
import android.os.Vibrator;
import android.util.Log;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.SurfaceHolder;
import android.view.SurfaceView;
import android.view.View;
import android.view.Window;
import android.view.WindowManager;
import android.widget.Toast;

import java.io.File;
import javax.microedition.lcdui.ResourceLoader;

public class MainActivity extends Activity {
    private static final String TAG = "SaintsRow2";
    private GameView gameView;
    private javax.microedition.midlet.MIDlet midlet;

    // Orientation: 0 = Landscape, 1 = Portrait (Default), 2 = Auto Sensor
    private int orientationMode = 1;
    // Display Mode: 0 = Fit Aspect (Console below), 1 = Fullscreen Stretch
    private int displayMode = 0;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);

        SharedPreferences sp = getSharedPreferences("SR2_PREFS", MODE_PRIVATE);
        orientationMode = sp.getInt("orientation_mode", 1);
        displayMode = sp.getInt("display_mode", 0);
        applyOrientation(orientationMode);

        // Fullscreen & Keep Screen On
        requestWindowFeature(Window.FEATURE_NO_TITLE);
        getWindow().setFlags(WindowManager.LayoutParams.FLAG_FULLSCREEN,
                WindowManager.LayoutParams.FLAG_FULLSCREEN);
        getWindow().addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON);

        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) {
            getWindow().getAttributes().layoutInDisplayCutoutMode =
                    WindowManager.LayoutParams.LAYOUT_IN_DISPLAY_CUTOUT_MODE_SHORT_EDGES;
        }

        ResourceLoader.appContext = getApplicationContext();
        System.setProperty("microedition.locale", "en");
        System.setProperty("microedition.platform", "Generic/MIDP2");

        // Cleanup corrupted 0-byte RMS files if any
        try {
            File rmsDir = new File(getFilesDir(), "rms");
            if (rmsDir.exists()) {
                File[] stores = rmsDir.listFiles();
                if (stores != null) {
                    for (File store : stores) {
                        File rec1 = new File(store, "1.rec");
                        if (rec1.exists() && rec1.length() == 0) {
                            rec1.delete();
                        }
                    }
                }
            }
        } catch (Throwable ignored) {}

        gameView = new GameView(this);
        setContentView(gameView);

        // Start SaintsRow2 MIDlet in background thread
        new Thread(new Runnable() {
            @Override
            public void run() {
                try {
                    Thread.sleep(150);
                    Log.i(TAG, "Starting SaintsRow2 MIDlet...");
                    Class<?> midletClass = Class.forName("SaintsRow2");
                    midlet = (javax.microedition.midlet.MIDlet) midletClass.getDeclaredConstructor().newInstance();
                    Log.i(TAG, "SaintsRow2 MIDlet started successfully!");
                } catch (Throwable t) {
                    Log.e(TAG, "Error starting SaintsRow2 MIDlet", t);
                }
            }
        }).start();
    }

    public void applyOrientation(int mode) {
        orientationMode = mode;
        if (mode == 0) {
            setRequestedOrientation(ActivityInfo.SCREEN_ORIENTATION_SENSOR_LANDSCAPE);
        } else if (mode == 1) {
            setRequestedOrientation(ActivityInfo.SCREEN_ORIENTATION_PORTRAIT);
        } else {
            setRequestedOrientation(ActivityInfo.SCREEN_ORIENTATION_USER);
        }
        getSharedPreferences("SR2_PREFS", MODE_PRIVATE).edit()
                .putInt("orientation_mode", orientationMode).apply();
    }

    @Override
    protected void onResume() {
        super.onResume();
        hideSystemUI();
    }

    private void hideSystemUI() {
        View decorView = getWindow().getDecorView();
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.KITKAT) {
            decorView.setSystemUiVisibility(
                    View.SYSTEM_UI_FLAG_LAYOUT_STABLE
                            | View.SYSTEM_UI_FLAG_LAYOUT_HIDE_NAVIGATION
                            | View.SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN
                            | View.SYSTEM_UI_FLAG_HIDE_NAVIGATION
                            | View.SYSTEM_UI_FLAG_FULLSCREEN
                            | View.SYSTEM_UI_FLAG_IMMERSIVE_STICKY);
        }
    }

    @Override
    protected void onDestroy() {
        super.onDestroy();
        if (midlet != null) {
            try {
                java.lang.reflect.Method m = midlet.getClass().getDeclaredMethod("destroyApp", boolean.class);
                m.setAccessible(true);
                m.invoke(midlet, true);
            } catch (Throwable ignored) {}
        }
    }

    @Override
    public void onBackPressed() {
        showMenuDialog();
    }

    public void showMenuDialog() {
        runOnUiThread(new Runnable() {
            @Override
            public void run() {
                String[] options = new String[]{
                        "⚡ Buka Menu Cheat Saints",
                        "📐 Mode Tampilan: " + (displayMode == 1 ? "Layar Penuh (Stretch)" : "Aspek Asli + Gamepad Besar"),
                        "🔄 Orientasi Layar: " + (orientationMode == 1 ? "Tegak (Portrait)" : (orientationMode == 0 ? "Mendatar (Landscape)" : "Auto Sensor")),
                        "🎯 Kecepatan Game (FPS): " + javax.microedition.lcdui.Canvas.getFpsDescription(),
                        "💾 Simpan Game Gangster",
                        "🚪 Keluar Game"
                };

                AlertDialog.Builder builder = new AlertDialog.Builder(MainActivity.this, AlertDialog.THEME_DEVICE_DEFAULT_DARK);
                builder.setTitle("⚙️ PENGATURAN SAINTS ROW 2");
                builder.setItems(options, new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        switch (which) {
                            case 0:
                                showCheatDialog();
                                return;
                            case 1:
                                displayMode = (displayMode + 1) % 2;
                                getSharedPreferences("SR2_PREFS", MODE_PRIVATE).edit()
                                        .putInt("display_mode", displayMode).apply();
                                if (gameView != null) {
                                    gameView.setDisplayMode(displayMode);
                                }
                                Toast.makeText(MainActivity.this, displayMode == 1 ? "Layar Penuh (Stretch)" : "Aspek Asli + Gamepad Besar", Toast.LENGTH_SHORT).show();
                                break;
                            case 2:
                                orientationMode = (orientationMode + 1) % 3;
                                applyOrientation(orientationMode);
                                break;
                            case 3:
                                int nextFps = javax.microedition.lcdui.Canvas.cycleFps();
                                Toast.makeText(MainActivity.this, "FPS: " + nextFps, Toast.LENGTH_SHORT).show();
                                break;
                            case 4:
                                dispatchSaveGame();
                                break;
                            case 5:
                                finish();
                                break;
                        }
                        hideSystemUI();
                    }
                });
                builder.setNegativeButton("Kembali", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        dialog.dismiss();
                        hideSystemUI();
                    }
                });
                builder.show();
            }
        });
    }

    public void showCheatDialog() {
        runOnUiThread(new Runnable() {
            @Override
            public void run() {
                String[] cheats = new String[]{
                        "💰 +$100.000 Kas Geng (Saints Cash)",
                        "🔫 Amunisi Max (Semua Senjata 999 Peluru)",
                        "⭐ Max Kills / Respect (Gangster Terkuat)",
                        "👑 Sultan 3rd Street Saints (Semua Max)",
                        "💾 Simpan Game Gangster Sekarang"
                };

                AlertDialog.Builder builder = new AlertDialog.Builder(MainActivity.this, AlertDialog.THEME_DEVICE_DEFAULT_DARK);
                builder.setTitle("⚜️ MENU CHEAT SAINTS ROW 2 ⚜️");
                builder.setItems(cheats, new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        switch (which) {
                            case 0:
                                dispatchCheatCash(100000);
                                break;
                            case 1:
                                dispatchCheatAmmo();
                                break;
                            case 2:
                                dispatchCheatRespect();
                                break;
                            case 3:
                                dispatchMaxGangster();
                                break;
                            case 4:
                                dispatchSaveGame();
                                break;
                        }
                        hideSystemUI();
                    }
                });
                builder.setNegativeButton("Kembali", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        dialog.dismiss();
                        hideSystemUI();
                    }
                });
                builder.show();
            }
        });
    }

    public void dispatchCheatCash(final int amount) {
        new Thread(new Runnable() {
            @Override
            public void run() {
                try {
                    Class<?> eClass = Class.forName("e");
                    java.lang.reflect.Method m = eClass.getDeclaredMethod("E", int.class);
                    m.setAccessible(true);
                    m.invoke(null, amount);
                    runOnUiThread(new Runnable() {
                        @Override
                        public void run() {
                            Toast.makeText(MainActivity.this, "💰 +$" + amount + " Kas Geng Berhasil Ditambahkan!", Toast.LENGTH_SHORT).show();
                        }
                    });
                } catch (Throwable t) {
                    Log.e(TAG, "Error adding cash", t);
                }
            }
        }).start();
    }

    public void dispatchCheatAmmo() {
        new Thread(new Runnable() {
            @Override
            public void run() {
                try {
                    Class<?> eClass = Class.forName("e");
                    java.lang.reflect.Field dtField = eClass.getDeclaredField("dT");
                    dtField.setAccessible(true);
                    Object[] dt = (Object[]) dtField.get(null);
                    if (dt != null && dt.length > 0 && dt[0] != null) {
                        Object player = dt[0];
                        Class<?> cClass = Class.forName("c");
                        java.lang.reflect.Field lField = cClass.getDeclaredField("l");
                        lField.setAccessible(true);
                        int[] ammo = (int[]) lField.get(player);
                        if (ammo != null) {
                            for (int i = 0; i < ammo.length; i++) {
                                ammo[i] = 999;
                            }
                        }
                    }
                    runOnUiThread(new Runnable() {
                        @Override
                        public void run() {
                            Toast.makeText(MainActivity.this, "🔫 Amunisi Semua Senjata Diatur ke 999!", Toast.LENGTH_SHORT).show();
                        }
                    });
                } catch (Throwable t) {
                    Log.e(TAG, "Error filling ammo", t);
                }
            }
        }).start();
    }

    public void dispatchCheatRespect() {
        new Thread(new Runnable() {
            @Override
            public void run() {
                try {
                    Class<?> eClass = Class.forName("e");
                    java.lang.reflect.Field asField = eClass.getDeclaredField("as");
                    asField.setAccessible(true);
                    asField.setInt(null, 999);
                    java.lang.reflect.Field avField = eClass.getDeclaredField("av");
                    avField.setAccessible(true);
                    avField.setInt(null, 999);
                    runOnUiThread(new Runnable() {
                        @Override
                        public void run() {
                            Toast.makeText(MainActivity.this, "⭐ Respect & Kills Diatur ke Maksimum (999)!", Toast.LENGTH_SHORT).show();
                        }
                    });
                } catch (Throwable t) {
                    Log.e(TAG, "Error setting respect", t);
                }
            }
        }).start();
    }

    public void dispatchMaxGangster() {
        dispatchCheatCash(500000);
        dispatchCheatAmmo();
        dispatchCheatRespect();
        Toast.makeText(this, "👑 SULTAN 3RD STREET SAINTS AKTIF!", Toast.LENGTH_SHORT).show();
    }

    public void dispatchSaveGame() {
        new Thread(new Runnable() {
            @Override
            public void run() {
                try {
                    javax.microedition.rms.RecordStore.flushAll();
                    runOnUiThread(new Runnable() {
                        @Override
                        public void run() {
                            Toast.makeText(MainActivity.this, "💾 Progres Saints Row 2 Berhasil Disimpan!", Toast.LENGTH_SHORT).show();
                        }
                    });
                } catch (Throwable t) {
                    Log.e(TAG, "Error saving game", t);
                }
            }
        }).start();
    }

    // =========================================================================
    // GameView: Native 240x320 Canvas + Saints Row Handheld Custom Edition Console
    // =========================================================================
    public static class GameView extends SurfaceView implements SurfaceHolder.Callback, Runnable {
        private final MainActivity activity;
        private final SurfaceHolder holder;
        private Thread renderThread;
        private volatile boolean running = false;

        private final Paint bitmapPaint = new Paint(Paint.FILTER_BITMAP_FLAG);
        private final Paint bgPaint = new Paint();
        private final Paint sideBezelPaint = new Paint();
        private final Matrix drawMatrix = new Matrix();
        private final RectF rectGame = new RectF();
        private final RectF rectConsole = new RectF();
        private int displayMode = 0; // 0 = Fit Aspect (Console below), 1 = Fullscreen Stretch

        // Top Floating Badges
        private final RectF rectCheatBtn = new RectF();
        private final RectF rectSettingBtn = new RectF();
        private final RectF drawRect = new RectF();
        private final RectF shineRect = new RectF();
        private final RectF innerRect = new RectF();
        private final RectF shadowRect = new RectF();

        // Softkeys
        private final RectF rectBtnSoftL = new RectF();
        private final RectF rectBtnSoftR = new RectF();

        // Large 8-Way Saints D-Pad Coordinates
        private float dpadCx, dpadCy, dpadRadius, dpadArmW, dpadDeadZone;
        private final RectF rectDpadCrossH = new RectF();
        private final RectF rectDpadCrossV = new RectF();
        private final RectF rectDpadCenterHub = new RectF();

        // Giant Action Buttons Positions and Radii (5-button cluster)
        private float btnFireCx, btnFireCy, btnFireRadius;
        private float btnCarCx, btnCarCy, btnCarRadius;
        private float btnWpnCx, btnWpnCy, btnWpnRadius;
        private float btnPhoneCx, btnPhoneCy, btnPhoneRadius;
        private float btnSpecCx, btnSpecCy, btnSpecRadius;

        // Key states
        private boolean keyUpPressed = false;
        private boolean keyDownPressed = false;
        private boolean keyLeftPressed = false;
        private boolean keyRightPressed = false;
        private boolean keyFirePressed = false;
        private boolean keyCarPressed = false;
        private boolean keyWeaponPressed = false;
        private boolean keyPhonePressed = false;
        private boolean keySpecialPressed = false;
        private boolean keySoftLPressed = false;
        private boolean keySoftRPressed = false;

        private boolean cheatPressed = false;
        private boolean settingPressed = false;

        // Themed Paints
        private final Paint cheatBgPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint settingBgPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint saintsGoldBorderPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint innerGoldBorderPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint shinePaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint textPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint shadowPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint watermarkPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint gripPaint = new Paint(Paint.ANTI_ALIAS_FLAG);

        private final Paint consoleBgPaint = new Paint();
        private final Paint consoleGoldTrim = new Paint(Paint.ANTI_ALIAS_FLAG);

        private final Paint dpadBasePaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint dpadBorderPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint dpadActivePaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint dpadArrowPaint = new Paint(Paint.ANTI_ALIAS_FLAG);

        private final Paint btnFirePaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint btnCarPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint btnWpnPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint btnPhonePaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint btnSpecPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint btnPressedGlow = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint btnBorderGold = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint btnLabelPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint btnSubLabelPaint = new Paint(Paint.ANTI_ALIAS_FLAG);

        private final Vibrator vibrator;

        public GameView(MainActivity context) {
            super(context);
            this.activity = context;
            this.holder = getHolder();
            this.holder.addCallback(this);
            this.vibrator = (Vibrator) context.getSystemService(Context.VIBRATOR_SERVICE);

            setFocusable(true);
            setFocusableInTouchMode(true);

            bgPaint.setColor(0xFF0A0314);
            sideBezelPaint.setColor(0xFF140722);

            shadowPaint.setColor(0x99000000);
            shadowPaint.setStyle(Paint.Style.FILL);

            saintsGoldBorderPaint.setColor(0xFFFFD700);
            saintsGoldBorderPaint.setStyle(Paint.Style.STROKE);
            saintsGoldBorderPaint.setStrokeWidth(3.0f);

            innerGoldBorderPaint.setColor(0x66FFFFFF);
            innerGoldBorderPaint.setStyle(Paint.Style.STROKE);
            innerGoldBorderPaint.setStrokeWidth(1.2f);

            shinePaint.setStyle(Paint.Style.FILL);

            consoleGoldTrim.setColor(0xFFFFD700);
            consoleGoldTrim.setStrokeWidth(2.5f);
            consoleGoldTrim.setStyle(Paint.Style.STROKE);

            watermarkPaint.setColor(0x18FFD700);
            watermarkPaint.setStyle(Paint.Style.FILL);
            watermarkPaint.setTextAlign(Paint.Align.CENTER);
            watermarkPaint.setTypeface(Typeface.create(Typeface.DEFAULT, Typeface.BOLD));

            gripPaint.setColor(0x22FFFFFF);
            gripPaint.setStyle(Paint.Style.STROKE);
            gripPaint.setStrokeWidth(2.0f);

            dpadBasePaint.setColor(0xFF1B0B2E);
            dpadBasePaint.setStyle(Paint.Style.FILL);

            dpadBorderPaint.setColor(0xFFAB47BC);
            dpadBorderPaint.setStyle(Paint.Style.STROKE);
            dpadBorderPaint.setStrokeWidth(3.2f);

            dpadActivePaint.setColor(0xFFE040FB);
            dpadActivePaint.setStyle(Paint.Style.FILL);

            dpadArrowPaint.setColor(0xFFFFD700);
            dpadArrowPaint.setStyle(Paint.Style.FILL);

            btnPressedGlow.setColor(0x99FFD700);
            btnPressedGlow.setStyle(Paint.Style.FILL);

            btnBorderGold.setColor(0xFFFFD700);
            btnBorderGold.setStyle(Paint.Style.STROKE);
            btnBorderGold.setStrokeWidth(3.2f);

            textPaint.setColor(0xFFFFFFFF);
            textPaint.setTextSize(34f);
            textPaint.setTypeface(Typeface.create(Typeface.DEFAULT, Typeface.BOLD));
            textPaint.setTextAlign(Paint.Align.CENTER);
            textPaint.setShadowLayer(4f, 1f, 2f, 0xDD000000);

            btnLabelPaint.setColor(0xFFFFFFFF);
            btnLabelPaint.setTextSize(32f);
            btnLabelPaint.setTypeface(Typeface.create(Typeface.DEFAULT, Typeface.BOLD));
            btnLabelPaint.setTextAlign(Paint.Align.CENTER);
            btnLabelPaint.setShadowLayer(4f, 1f, 2f, 0xDD000000);

            btnSubLabelPaint.setColor(0xFFFFE082);
            btnSubLabelPaint.setTextSize(22f);
            btnSubLabelPaint.setTypeface(Typeface.create(Typeface.DEFAULT, Typeface.BOLD));
            btnSubLabelPaint.setTextAlign(Paint.Align.CENTER);
        }

        public void setDisplayMode(int mode) {
            this.displayMode = mode;
            updateGameLayout(getWidth(), getHeight());
        }

        @Override
        public void surfaceCreated(SurfaceHolder holder) {
            running = true;
            renderThread = new Thread(this, "GameRenderThread");
            renderThread.start();
        }

        @Override
        public void surfaceChanged(SurfaceHolder holder, int format, int width, int height) {
            updateGameLayout(width, height);
        }

        @Override
        public void surfaceDestroyed(SurfaceHolder holder) {
            running = false;
            if (renderThread != null) {
                try {
                    renderThread.join(500);
                } catch (InterruptedException ignored) {}
                renderThread = null;
            }
        }

        private void updateGameLayout(int w, int h) {
            if (w <= 0 || h <= 0) return;

            final float baseW = 240f;
            final float baseH = 320f;
            float density = getResources().getDisplayMetrics().density;

            if (displayMode == 1) { // Fullscreen Stretch
                float sx = (float) w / baseW;
                float sy = (float) h / baseH;
                drawMatrix.setScale(sx, sy);
                rectGame.set(0, 0, w, h);
                rectConsole.set(0, h * 0.46f, w, h);
            } else { // Fit Game at top, zero wasted top margin, massive full console below
                float minConsoleH = Math.max(h * 0.50f, 380f * density);
                minConsoleH = Math.min(minConsoleH, h * 0.56f);

                float maxGameH = h - minConsoleH;
                float scale = Math.min((float) w / baseW, maxGameH / baseH);
                float dw = baseW * scale;
                float dh = baseH * scale;
                float dx = (w - dw) / 2f;
                float dy = 0f; // Directly at top! Zero wasted space above game

                drawMatrix.setScale(scale, scale);
                drawMatrix.postTranslate(dx, dy);
                rectGame.set(dx, dy, dx + dw, dy + dh);
                rectConsole.set(0, rectGame.bottom, w, h);
            }

            float cTop = rectConsole.top;
            float cH = h - cTop;

            // Top Floating Badges on Game Screen
            float badgeW = 95f * density;
            float badgeH = 34f * density;
            float badgePad = 8f * density;
            rectCheatBtn.set(badgePad, badgePad, badgePad + badgeW, badgePad + badgeH);
            rectSettingBtn.set(w - badgeW - badgePad, badgePad, w - badgePad, badgePad + badgeH);

            // Shaders for Badges & Buttons
            cheatBgPaint.setShader(new LinearGradient(
                    0, 0, 0, badgeH,
                    0xEE7B1FA2, 0xEE4A148C,
                    Shader.TileMode.CLAMP));

            settingBgPaint.setShader(new LinearGradient(
                    0, 0, 0, badgeH,
                    0xEE37474F, 0xEE1E1E24,
                    Shader.TileMode.CLAMP));

            // Console Background Gradient
            consoleBgPaint.setShader(new LinearGradient(
                    0, cTop,
                    0, h,
                    0xFF1D0933, 0xFF0A0314,
                    Shader.TileMode.CLAMP));

            // Top Softkeys row in console (Menu & Select)
            float skW = 105f * density;
            float skH = 42f * density;
            float skY = cTop + 8f * density;
            rectBtnSoftL.set(12f * density, skY, 12f * density + skW, skY + skH);
            rectBtnSoftR.set(w - 12f * density - skW, skY, w - 12f * density, skY + skH);

            // Main Control Area below the softkeys
            float ctrlTop = skY + skH + 6f * density;
            float ctrlH = h - ctrlTop - 6f * density;

            // =================================================================
            // 1. GIGANTIC 8-WAY D-PAD (Left Column)
            // =================================================================
            dpadCx = w * 0.23f;
            dpadCy = ctrlTop + (ctrlH * 0.50f);
            dpadRadius = Math.min(w * 0.22f, ctrlH * 0.44f);
            dpadArmW = dpadRadius * 0.56f;
            dpadDeadZone = dpadRadius * 0.22f;

            rectDpadCrossH.set(dpadCx - dpadRadius, dpadCy - dpadArmW / 2f, dpadCx + dpadRadius, dpadCy + dpadArmW / 2f);
            rectDpadCrossV.set(dpadCx - dpadArmW / 2f, dpadCy - dpadRadius, dpadCx + dpadArmW / 2f, dpadCy + dpadRadius);
            rectDpadCenterHub.set(dpadCx - dpadArmW / 2f, dpadCy - dpadArmW / 2f, dpadCx + dpadArmW / 2f, dpadCy + dpadArmW / 2f);

            // =================================================================
            // 2. GIGANTIC ACTION BUTTONS CLUSTER (Right Column)
            // =================================================================
            float actCx = w * 0.77f;
            float actCy = ctrlTop + (ctrlH * 0.50f);
            float spread = Math.min(w * 0.16f, ctrlH * 0.36f);

            // Button 1 (South): 💥 TEMBAK / AKSI (Key 5 / FIRE) - Extra Large!
            btnFireRadius = Math.min(48f * density, spread * 0.72f);
            btnFireCx = actCx;
            btnFireCy = actCy + (spread * 0.88f);

            // Button 2 (North): 🚗 MOBIL / BAJAK (Key 7 / 9)
            btnCarRadius = Math.min(40f * density, spread * 0.62f);
            btnCarCx = actCx;
            btnCarCy = actCy - (spread * 0.88f);

            // Button 3 (West): 🔄 GANTI SENJATA (Key 0)
            btnWpnRadius = Math.min(40f * density, spread * 0.62f);
            btnWpnCx = actCx - (spread * 0.95f);
            btnWpnCy = actCy;

            // Button 4 (East): 📞 HP / HOMIES (Key #)
            btnPhoneRadius = Math.min(40f * density, spread * 0.62f);
            btnPhoneCx = actCx + (spread * 0.95f);
            btnPhoneCy = actCy;

            // Button 5 (North-East): ⭐ PETA / RESPECT (Key *)
            btnSpecRadius = Math.min(32f * density, spread * 0.50f);
            btnSpecCx = actCx + (spread * 0.82f);
            btnSpecCy = actCy - (spread * 0.92f);

            // Shaders for Action Buttons
            btnFirePaint.setShader(new LinearGradient(
                    btnFireCx, btnFireCy - btnFireRadius,
                    btnFireCx, btnFireCy + btnFireRadius,
                    0xFF8E24AA, 0xFF4A148C,
                    Shader.TileMode.CLAMP));

            btnCarPaint.setShader(new LinearGradient(
                    btnCarCx, btnCarCy - btnCarRadius,
                    btnCarCx, btnCarCy + btnCarRadius,
                    0xFFFFA000, 0xFFFF6F00,
                    Shader.TileMode.CLAMP));

            btnWpnPaint.setShader(new LinearGradient(
                    btnWpnCx, btnWpnCy - btnWpnRadius,
                    btnWpnCx, btnWpnCy + btnWpnRadius,
                    0xFF3D5AFE, 0xFF1A237E,
                    Shader.TileMode.CLAMP));

            btnPhonePaint.setShader(new LinearGradient(
                    btnPhoneCx, btnPhoneCy - btnPhoneRadius,
                    btnPhoneCx, btnPhoneCy + btnPhoneRadius,
                    0xFF9C27B0, 0xFF311B92,
                    Shader.TileMode.CLAMP));

            btnSpecPaint.setShader(new LinearGradient(
                    btnSpecCx, btnSpecCy - btnSpecRadius,
                    btnSpecCx, btnSpecCy + btnSpecRadius,
                    0xFFFFD700, 0xFFFF8F00,
                    Shader.TileMode.CLAMP));
        }

        @Override
        public void run() {
            while (running) {
                Canvas c = null;
                try {
                    c = holder.lockCanvas();
                    if (c != null) {
                        float density = getResources().getDisplayMetrics().density;

                        // 1. Clear background
                        c.drawRect(0, 0, getWidth(), getHeight(), bgPaint);

                        // 2. Draw styled sidebar bezels if game has side margins
                        if (displayMode == 0 && rectGame.left > 0) {
                            c.drawRect(0, 0, rectGame.left, rectGame.bottom, sideBezelPaint);
                            c.drawRect(rectGame.right, 0, getWidth(), rectGame.bottom, sideBezelPaint);

                            // Subtle gold Fleur-de-lis watermark on side bezels
                            Paint sideWm = new Paint(watermarkPaint);
                            sideWm.setTextSize(36f * density);
                            c.drawText("⚜", rectGame.left / 2f, rectGame.centerY(), sideWm);
                            c.drawText("⚜", (rectGame.right + getWidth()) / 2f, rectGame.centerY(), sideWm);
                        }

                        // 3. Draw Native 240x320 Game Framebuffer
                        Bitmap bm = javax.microedition.lcdui.Canvas.displayBitmap;
                        if (bm != null) {
                            synchronized (javax.microedition.lcdui.Canvas.swapLock) {
                                c.drawBitmap(bm, drawMatrix, bitmapPaint);
                            }
                        }

                        // Gold border around game
                        if (displayMode == 0) {
                            c.drawRoundRect(rectGame, 6f, 6f, saintsGoldBorderPaint);
                        }

                        // 4. Draw Console Background & Dividers
                        c.drawRect(rectConsole, consoleBgPaint);
                        c.drawLine(0, rectConsole.top, getWidth(), rectConsole.top, consoleGoldTrim);
                        c.drawLine(0, rectConsole.top + 2.5f * density, getWidth(), rectConsole.top + 2.5f * density, innerGoldBorderPaint);

                        // Side grip texture
                        float gH = rectConsole.height() * 0.60f;
                        float gY = rectConsole.centerY() - gH / 2f;
                        for (int line = 0; line < 6; line++) {
                            float ly = gY + line * 14f * density;
                            c.drawLine(4f * density, ly, 14f * density, ly + 8f * density, gripPaint);
                            c.drawLine(getWidth() - 14f * density, ly, getWidth() - 4f * density, ly + 8f * density, gripPaint);
                        }

                        // 5. Draw Virtual On-Screen Gamepad
                        drawSaintsGamepad(c);

                        // 6. Draw Top Floating Badges
                        drawThemedPlaque(c, rectCheatBtn, "⚜ CHEAT", cheatBgPaint, cheatPressed);
                        drawThemedPlaque(c, rectSettingBtn, "⚙ OPSI", settingBgPaint, settingPressed);
                    }
                } catch (Throwable t) {
                    Log.e(TAG, "Render loop error", t);
                } finally {
                    if (c != null) {
                        try {
                            holder.unlockCanvasAndPost(c);
                        } catch (Throwable ignored) {}
                    }
                }

                try {
                    Thread.sleep(14); // ~70 FPS smooth refresh
                } catch (InterruptedException ignored) {}
            }
        }

        private void drawSaintsGamepad(Canvas c) {
            float density = getResources().getDisplayMetrics().density;

            // =================================================================
            // 1. SOFTKEYS ROW & CENTER EMBLEM
            // =================================================================
            drawSoftkey(c, rectBtnSoftL, "◀ MENU", keySoftLPressed);
            drawSoftkey(c, rectBtnSoftR, "PILIH ▶", keySoftRPressed);

            // Center Saints Header text
            Paint hdrPaint = new Paint(textPaint);
            hdrPaint.setTextSize(20f * density);
            hdrPaint.setColor(0xFFFFD700);
            float hty = rectBtnSoftL.centerY() - ((hdrPaint.descent() + hdrPaint.ascent()) / 2f);
            c.drawText("⚜️ 3RD STREET SAINTS ⚜️", getWidth() / 2f, hty, hdrPaint);

            // Center console subtle watermark
            watermarkPaint.setTextSize(54f * density);
            c.drawText("⚜", getWidth() / 2f, dpadCy + 14f * density, watermarkPaint);

            // =================================================================
            // 3. LARGE 8-WAY INTEGRATED CROSS D-PAD
            // =================================================================
            float r = 12f * density;

            // Base cross shadow
            shadowRect.set(rectDpadCrossH.left + 2f, rectDpadCrossH.top + 3f, rectDpadCrossH.right + 2f, rectDpadCrossH.bottom + 3f);
            c.drawRoundRect(shadowRect, r, r, shadowPaint);
            shadowRect.set(rectDpadCrossV.left + 2f, rectDpadCrossV.top + 3f, rectDpadCrossV.right + 2f, rectDpadCrossV.bottom + 3f);
            c.drawRoundRect(shadowRect, r, r, shadowPaint);

            // Base Cross Body
            c.drawRoundRect(rectDpadCrossH, r, r, dpadBasePaint);
            c.drawRoundRect(rectDpadCrossV, r, r, dpadBasePaint);

            // Highlight Active Arms
            if (keyLeftPressed) {
                RectF arm = new RectF(rectDpadCrossH.left, rectDpadCrossH.top, dpadCx, rectDpadCrossH.bottom);
                c.drawRoundRect(arm, r, r, dpadActivePaint);
            }
            if (keyRightPressed) {
                RectF arm = new RectF(dpadCx, rectDpadCrossH.top, rectDpadCrossH.right, rectDpadCrossH.bottom);
                c.drawRoundRect(arm, r, r, dpadActivePaint);
            }
            if (keyUpPressed) {
                RectF arm = new RectF(rectDpadCrossV.left, rectDpadCrossV.top, rectDpadCrossV.right, dpadCy);
                c.drawRoundRect(arm, r, r, dpadActivePaint);
            }
            if (keyDownPressed) {
                RectF arm = new RectF(rectDpadCrossV.left, dpadCy, rectDpadCrossV.right, rectDpadCrossV.bottom);
                c.drawRoundRect(arm, r, r, dpadActivePaint);
            }

            // Outer Neon Border
            c.drawRoundRect(rectDpadCrossH, r, r, dpadBorderPaint);
            c.drawRoundRect(rectDpadCrossV, r, r, dpadBorderPaint);

            // Center Gold Fleur-de-lis Stud
            c.drawCircle(dpadCx, dpadCy, dpadArmW * 0.45f, dpadBasePaint);
            c.drawCircle(dpadCx, dpadCy, dpadArmW * 0.45f, btnBorderGold);
            Paint centerGoldText = new Paint(textPaint);
            centerGoldText.setTextSize(24f * density);
            centerGoldText.setColor(0xFFFFD700);
            c.drawText("⚜", dpadCx, dpadCy - ((centerGoldText.descent() + centerGoldText.ascent()) / 2f), centerGoldText);

            // Directional Arrows
            drawDpadArrow(c, dpadCx, rectDpadCrossV.top + (18f * density), "▲", keyUpPressed);
            drawDpadArrow(c, dpadCx, rectDpadCrossV.bottom - (18f * density), "▼", keyDownPressed);
            drawDpadArrow(c, rectDpadCrossH.left + (18f * density), dpadCy, "◀", keyLeftPressed);
            drawDpadArrow(c, rectDpadCrossH.right - (18f * density), dpadCy, "▶", keyRightPressed);

            // =================================================================
            // 4. LARGE ACTION BUTTONS CLUSTER
            // =================================================================
            // Button 1: TEMBAK / AKSI (Primary Big Button - South)
            drawRoundActionButton(c, btnFireCx, btnFireCy, btnFireRadius, "💥 AKSI", "TEMBAK", btnFirePaint, keyFirePressed);

            // Button 2: MOBIL / BAJAK (North)
            drawRoundActionButton(c, btnCarCx, btnCarCy, btnCarRadius, "🚗", "MOBIL", btnCarPaint, keyCarPressed);

            // Button 3: GANTI SENJATA (West)
            drawRoundActionButton(c, btnWpnCx, btnWpnCy, btnWpnRadius, "🔄", "SENJATA", btnWpnPaint, keyWeaponPressed);

            // Button 4: HP / HOMIES (East)
            drawRoundActionButton(c, btnPhoneCx, btnPhoneCy, btnPhoneRadius, "📞", "HOMIES", btnPhonePaint, keyPhonePressed);

            // Button 5: PETA / RESPECT (North-East)
            drawRoundActionButton(c, btnSpecCx, btnSpecCy, btnSpecRadius, "⭐", "PETA", btnSpecPaint, keySpecialPressed);
        }

        private void drawDpadArrow(Canvas c, float x, float y, String arrow, boolean active) {
            Paint p = new Paint(textPaint);
            p.setTextSize(24f * getResources().getDisplayMetrics().density);
            p.setColor(active ? 0xFFFFFFFF : 0xFFFFD700);
            float ty = y - ((p.descent() + p.ascent()) / 2f);
            c.drawText(arrow, x, ty, p);
        }

        private void drawRoundActionButton(Canvas c, float cx, float cy, float radius, String mainTxt, String subTxt, Paint paint, boolean pressed) {
            float density = getResources().getDisplayMetrics().density;

            // Drop Shadow
            if (!pressed) {
                c.drawCircle(cx + 2f * density, cy + 3.5f * density, radius, shadowPaint);
            }

            // Main Body
            c.drawCircle(cx, cy, radius, paint);

            // Pressed Glow or Gloss
            if (pressed) {
                c.drawCircle(cx, cy, radius, btnPressedGlow);
            } else {
                shineRect.set(cx - radius * 0.7f, cy - radius * 0.85f, cx + radius * 0.7f, cy - radius * 0.15f);
                shinePaint.setColor(0x35FFFFFF);
                c.drawOval(shineRect, shinePaint);
            }

            // Gold Outer Ring
            c.drawCircle(cx, cy, radius, btnBorderGold);

            // Inner Ring
            c.drawCircle(cx, cy, radius - 2.5f * density, innerGoldBorderPaint);

            // Text Labels
            btnLabelPaint.setTextSize(radius * 0.58f);
            btnSubLabelPaint.setTextSize(radius * 0.32f);

            if (subTxt != null && !subTxt.isEmpty()) {
                float my = cy - (radius * 0.08f);
                float ty1 = my - ((btnLabelPaint.descent() + btnLabelPaint.ascent()) / 2f);
                c.drawText(mainTxt, cx, ty1, btnLabelPaint);

                float ty2 = cy + (radius * 0.52f);
                c.drawText(subTxt, cx, ty2, btnSubLabelPaint);
            } else {
                float ty = cy - ((btnLabelPaint.descent() + btnLabelPaint.ascent()) / 2f);
                c.drawText(mainTxt, cx, ty, btnLabelPaint);
            }
        }

        private void drawSoftkey(Canvas c, RectF rect, String text, boolean pressed) {
            float density = getResources().getDisplayMetrics().density;
            float r = 8f * density;

            c.drawRoundRect(rect, r, r, pressed ? dpadActivePaint : dpadBasePaint);
            c.drawRoundRect(rect, r, r, btnBorderGold);

            Paint p = new Paint(textPaint);
            p.setTextSize(18f * density);
            p.setColor(pressed ? 0xFFFFFFFF : 0xFFFFD700);
            float ty = rect.centerY() - ((p.descent() + p.ascent()) / 2f);
            c.drawText(text, rect.centerX(), ty, p);
        }

        private void drawThemedPlaque(Canvas c, RectF baseRect, String text, Paint bgP, boolean pressed) {
            float density = getResources().getDisplayMetrics().density;
            float r = 10f * density;
            float pressDy = pressed ? (2.5f * density) : 0f;
            drawRect.set(baseRect.left, baseRect.top + pressDy, baseRect.right, baseRect.bottom + pressDy);

            // 1. Soft Drop Shadow
            if (!pressed) {
                shadowRect.set(baseRect.left + (1.5f * density), baseRect.top + (3.0f * density),
                               baseRect.right + (1.5f * density), baseRect.bottom + (4.0f * density));
                c.drawRoundRect(shadowRect, r, r, shadowPaint);
            }

            // 2. Main Plank Body
            c.drawRoundRect(drawRect, r, r, bgP);

            // 3. Top Gloss or Pressed Darkening
            if (pressed) {
                shineRect.set(drawRect);
                shinePaint.setColor(0x35000000);
                c.drawRoundRect(shineRect, r, r, shinePaint);
            } else {
                shineRect.set(drawRect.left + (2f * density), drawRect.top + (2f * density),
                              drawRect.right - (2f * density), drawRect.centerY());
                shinePaint.setColor(0x33FFFFFF);
                c.drawRoundRect(shineRect, r - (2f * density), r - (2f * density), shinePaint);
            }

            // 4. Inner border
            innerRect.set(drawRect.left + (2.5f * density), drawRect.top + (2.5f * density),
                          drawRect.right - (2.5f * density), drawRect.bottom - (2.5f * density));
            c.drawRoundRect(innerRect, r - (1.5f * density), r - (1.5f * density), innerGoldBorderPaint);

            // 5. Outer border
            c.drawRoundRect(drawRect, r, r, saintsGoldBorderPaint);

            // 6. Embossed Text
            textPaint.setTextSize(22f * density);
            float ty = drawRect.centerY() - ((textPaint.descent() + textPaint.ascent()) / 2f);
            c.drawText(text, drawRect.centerX(), ty, textPaint);
        }

        private void vibrate(int ms) {
            if (vibrator != null) {
                try {
                    vibrator.vibrate(ms);
                } catch (Throwable ignored) {}
            }
        }

        private void sendKey(int keyCode, boolean down) {
            javax.microedition.lcdui.Canvas c = javax.microedition.lcdui.Canvas.currentInstance;
            if (c != null) {
                if (down) {
                    c.keyPressed(keyCode);
                } else {
                    c.keyReleased(keyCode);
                }
            }
        }

        @Override
        public boolean onTouchEvent(MotionEvent event) {
            int action = event.getActionMasked();
            int actionIndex = event.getActionIndex();
            int pointerCount = event.getPointerCount();

            // Check top floating badges on tap down
            if (action == MotionEvent.ACTION_DOWN || action == MotionEvent.ACTION_POINTER_DOWN) {
                float ax = event.getX(actionIndex);
                float ay = event.getY(actionIndex);

                if (rectCheatBtn.contains(ax, ay)) {
                    cheatPressed = true;
                    vibrate(25);
                    activity.showCheatDialog();
                    return true;
                }
                if (rectSettingBtn.contains(ax, ay)) {
                    settingPressed = true;
                    vibrate(25);
                    activity.showMenuDialog();
                    return true;
                }
            } else if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL) {
                cheatPressed = false;
                settingPressed = false;
            }

            // Reset virtual states
            boolean up = false, down = false, left = false, right = false;
            boolean fire = false, car = false, weapon = false, phone = false, special = false;
            boolean softL = false, softR = false;

            if (action != MotionEvent.ACTION_UP && action != MotionEvent.ACTION_CANCEL) {
                for (int i = 0; i < pointerCount; i++) {
                    float px = event.getX(i);
                    float py = event.getY(i);

                    // =========================================================
                    // 1. D-PAD TOUCH EVALUATION (Smooth 8-Way Vector Detection)
                    // =========================================================
                    float dx = px - dpadCx;
                    float dy = py - dpadCy;
                    float dist = (float) Math.hypot(dx, dy);

                    if (dist >= dpadDeadZone && dist <= dpadRadius * 1.40f) {
                        double angle = Math.toDegrees(Math.atan2(dy, dx)); // -180 to +180

                        if (angle >= -157.5 && angle <= -22.5) up = true;
                        if (angle >= 22.5 && angle <= 157.5) down = true;
                        if (angle > 112.5 || angle < -112.5) left = true;
                        if (angle >= -67.5 && angle <= 67.5) right = true;
                    }

                    // Direct cross arm touch bounds fallback
                    if (rectDpadCrossH.contains(px, py)) {
                        if (px < dpadCx - dpadDeadZone) left = true;
                        else if (px > dpadCx + dpadDeadZone) right = true;
                    }
                    if (rectDpadCrossV.contains(px, py)) {
                        if (py < dpadCy - dpadDeadZone) up = true;
                        else if (py > dpadCy + dpadDeadZone) down = true;
                    }

                    // =========================================================
                    // 2. ACTION BUTTONS TOUCH EVALUATION (With generous padding)
                    // =========================================================
                    if (Math.hypot(px - btnFireCx, py - btnFireCy) <= btnFireRadius * 1.30f) fire = true;
                    if (Math.hypot(px - btnCarCx, py - btnCarCy) <= btnCarRadius * 1.30f) car = true;
                    if (Math.hypot(px - btnWpnCx, py - btnWpnCy) <= btnWpnRadius * 1.30f) weapon = true;
                    if (Math.hypot(px - btnPhoneCx, py - btnPhoneCy) <= btnPhoneRadius * 1.30f) phone = true;
                    if (Math.hypot(px - btnSpecCx, py - btnSpecCy) <= btnSpecRadius * 1.30f) special = true;

                    // Softkeys
                    if (rectBtnSoftL.contains(px, py)) softL = true;
                    if (rectBtnSoftR.contains(px, py)) softR = true;

                    // Direct touch on game screen mapped to FIRE
                    if (rectGame.contains(px, py)) {
                        fire = true;
                    }
                }
            }

            // Dispatch state transitions with vibration
            if (up != keyUpPressed) {
                keyUpPressed = up;
                if (up) vibrate(15);
                sendKey(javax.microedition.lcdui.Canvas.UP, up);
                sendKey(50, up); // KEY_NUM2
            }
            if (down != keyDownPressed) {
                keyDownPressed = down;
                if (down) vibrate(15);
                sendKey(javax.microedition.lcdui.Canvas.DOWN, down);
                sendKey(56, down); // KEY_NUM8
            }
            if (left != keyLeftPressed) {
                keyLeftPressed = left;
                if (left) vibrate(15);
                sendKey(javax.microedition.lcdui.Canvas.LEFT, left);
                sendKey(52, left); // KEY_NUM4
            }
            if (right != keyRightPressed) {
                keyRightPressed = right;
                if (right) vibrate(15);
                sendKey(javax.microedition.lcdui.Canvas.RIGHT, right);
                sendKey(54, right); // KEY_NUM6
            }
            if (fire != keyFirePressed) {
                keyFirePressed = fire;
                if (fire) vibrate(20);
                sendKey(javax.microedition.lcdui.Canvas.FIRE, fire);
                sendKey(53, fire); // KEY_NUM5
            }
            if (car != keyCarPressed) {
                keyCarPressed = car;
                if (car) vibrate(20);
                sendKey(55, car); // KEY_NUM7 (Enter/exit vehicle)
                sendKey(57, car); // KEY_NUM9 fallback
            }
            if (weapon != keyWeaponPressed) {
                keyWeaponPressed = weapon;
                if (weapon) vibrate(20);
                sendKey(48, weapon); // KEY_NUM0 (Switch weapon)
            }
            if (phone != keyPhonePressed) {
                keyPhonePressed = phone;
                if (phone) vibrate(20);
                sendKey(35, phone); // KEY_NUMPOUND ('#') (Call homies / horn)
            }
            if (special != keySpecialPressed) {
                keySpecialPressed = special;
                if (special) vibrate(20);
                sendKey(42, special); // KEY_STAR ('*') (Map / respect)
            }
            if (softL != keySoftLPressed) {
                keySoftLPressed = softL;
                if (softL) vibrate(20);
                sendKey(-6, softL); // Softkey 1 / Menu
            }
            if (softR != keySoftRPressed) {
                keySoftRPressed = softR;
                if (softR) vibrate(20);
                sendKey(-7, softR); // Softkey 2
            }

            return true;
        }
    }
}
