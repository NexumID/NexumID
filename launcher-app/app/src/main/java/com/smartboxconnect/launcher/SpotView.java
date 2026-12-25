package com.smartboxconnect.launcher;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Color;
import android.graphics.Typeface;
import android.media.MediaPlayer;
import android.text.TextUtils;
import android.view.SurfaceHolder;
import android.view.SurfaceView;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;

import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;

/**
 * Espacio libre del inicio: muestra la imagen, el video o el mensaje que se active desde BoxiHub.
 * El video parte sin sonido y suelta el decodificador apenas se abre otra app.
 */
final class SpotView extends FrameLayout {
    /** Después de estas vueltas queda en el último cuadro, para no tener el equipo trabajando todo el día. */
    private static final int PLAYS = 5;

    private final float density;
    private final Runnable failed;
    /** Ancho dividido por alto; 0 si es un mensaje. */
    private float ratio;
    private File video;
    private SurfaceHolder surface;
    private MediaPlayer player;
    private boolean running;
    private boolean sound;
    private int plays;
    private int version;
    private TextView message;

    SpotView(Context context, Runnable failed) {
        super(context);
        this.failed = failed;
        density = getResources().getDisplayMetrics().density;
    }

    /** Usa solo el lugar disponible, sin deformar ni cortar lo que se muestra. */
    @Override
    protected void onMeasure(int widthSpec, int heightSpec) {
        int width = MeasureSpec.getSize(widthSpec);
        int height = MeasureSpec.getSize(heightSpec);
        if (ratio <= 0) {
            super.onMeasure(MeasureSpec.makeMeasureSpec(width, MeasureSpec.EXACTLY),
                    MeasureSpec.makeMeasureSpec(height, MeasureSpec.AT_MOST));
            return;
        }
        int border = getPaddingLeft() * 2;
        float w = Math.max(0, Math.min(width - border, (height - border) * ratio));
        super.onMeasure(MeasureSpec.makeMeasureSpec(Math.round(w) + border, MeasureSpec.EXACTLY),
                MeasureSpec.makeMeasureSpec(Math.round(w / ratio) + border, MeasureSpec.EXACTLY));
    }

    void show(News.Space space) {
        clear();
        if (space == null) return;
        ratio = space.ratio;
        if ("mensaje".equals(space.type)) {
            showMessage(space);
        } else if ("imagen".equals(space.type)) {
            showImage(space.file);
        } else {
            showVideo(space.file);
        }
    }

    private void clear() {
        version++;
        release();
        video = null;
        surface = null;
        sound = false;
        message = null;
        ratio = 0;
        removeAllViews();
        int border = Math.round(5 * density);
        setPadding(border, border, border, border);
    }

    private void showMessage(News.Space space) {
        LinearLayout box = new LinearLayout(getContext());
        box.setOrientation(LinearLayout.VERTICAL);
        int side = Math.round(14 * density);
        box.setPadding(side, Math.round(11 * density), side, Math.round(12 * density));
        boolean small = getResources().getConfiguration().screenHeightDp < 430;
        if (!space.title.isEmpty()) {
            TextView title = new TextView(getContext());
            title.setText(space.title);
            title.setTextColor(Color.WHITE);
            title.setTextSize(small ? 16 : 22);
            title.setTypeface(null, Typeface.BOLD);
            title.setMaxLines(2);
            title.setEllipsize(TextUtils.TruncateAt.END);
            box.addView(title);
        }
        if (!space.text.isEmpty()) {
            message = new TextView(getContext());
            message.setText(space.text);
            message.setTextColor(Color.rgb(214, 224, 238));
            message.setTextSize(small ? 11 : 15);
            message.setEllipsize(TextUtils.TruncateAt.END);
            message.setPadding(0, Math.round((space.title.isEmpty() ? 0 : 5) * density), 0, 0);
            box.addView(message);
        }
        addView(box, new LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT));
    }

    /** Con un aviso debajo hay menos alto: el mensaje se acorta con puntos suspensivos. */
    void setTight(boolean tight) {
        if (message != null) message.setMaxLines(tight ? 2 : 5);
    }

    private void showImage(File file) {
        ImageView image = new ImageView(getContext());
        image.setScaleType(ImageView.ScaleType.FIT_CENTER);
        addView(image, new LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.MATCH_PARENT));
        int id = version;
        int target = getResources().getDisplayMetrics().widthPixels / 2;
        new Thread(() -> {
            BitmapFactory.Options options = new BitmapFactory.Options();
            options.inJustDecodeBounds = true;
            BitmapFactory.decodeFile(file.getPath(), options);
            options.inJustDecodeBounds = false;
            options.inSampleSize = 1;
            while (options.outWidth / (options.inSampleSize * 2) >= target) options.inSampleSize *= 2;
            Bitmap bitmap = BitmapFactory.decodeFile(file.getPath(), options);
            image.post(() -> {
                if (id != version) return;
                if (bitmap == null) {
                    failed.run();
                    return;
                }
                ratio = bitmap.getWidth() / (float) bitmap.getHeight();
                image.setImageBitmap(bitmap);
                requestLayout();
            });
        }, "espacio").start();
    }

    private void showVideo(File file) {
        video = file;
        SurfaceView view = new SurfaceView(getContext());
        view.getHolder().addCallback(new SurfaceHolder.Callback() {
            @Override
            public void surfaceCreated(SurfaceHolder holder) {
                surface = holder;
                play();
            }

            @Override
            public void surfaceChanged(SurfaceHolder holder, int format, int width, int height) {
            }

            @Override
            public void surfaceDestroyed(SurfaceHolder holder) {
                if (surface != holder) return;
                surface = null;
                release();
            }
        });
        addView(view, new LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.MATCH_PARENT));
    }

    void setRunning(boolean value) {
        running = value;
        if (value) {
            play();
        } else {
            sound = false;
            release();
        }
    }

    private void play() {
        if (!running || video == null || surface == null || player != null) return;
        MediaPlayer next = new MediaPlayer();
        player = next;
        plays = 0;
        try (FileInputStream in = new FileInputStream(video)) {
            next.setDataSource(in.getFD());
            next.setDisplay(surface);
            next.setVolume(0, 0);
            next.setOnVideoSizeChangedListener((p, width, height) -> {
                if (p != player || width <= 0 || height <= 0) return;
                ratio = width / (float) height;
                requestLayout();
            });
            next.setOnPreparedListener(p -> {
                if (p != player) return;
                p.setVolume(sound ? 1 : 0, sound ? 1 : 0);
                p.start();
            });
            next.setOnCompletionListener(p -> {
                if (p == player && ++plays < PLAYS) p.start();
            });
            next.setOnErrorListener((p, what, extra) -> {
                if (p == player) {
                    release();
                    post(failed);
                }
                return true;
            });
            next.prepareAsync();
        } catch (IOException | RuntimeException e) {
            release();
            post(failed);
        }
    }

    /** OK sobre el video: con sonido o sin sonido. Devuelve cómo quedó. */
    boolean toggleSound() {
        sound = !sound;
        if (player != null) {
            try {
                player.setVolume(sound ? 1 : 0, sound ? 1 : 0);
                if (sound && plays >= PLAYS) {
                    plays = PLAYS - 1;
                    player.start();
                }
            } catch (IllegalStateException ignored) {
                // Todavía se está preparando: toma el valor al partir
            }
        }
        return sound;
    }

    private void release() {
        MediaPlayer old = player;
        player = null;
        if (old != null) old.release();
    }

    boolean showing() {
        return getVisibility() == View.VISIBLE;
    }
}
