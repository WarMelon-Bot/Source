package com.zeq2lite;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.util.SparseArray;
import android.view.MotionEvent;
import android.view.View;

import org.libsdl.app.SDLActivity;

/**
 * Transparent in-game touch overlay.
 *
 * Movement is injected through the engine's normal console commands so the
 * exact same actions are used as with a keyboard/gamepad.  Camera look is
 * forwarded to CL_MouseEvent through the JNI bridge.  The whole overlay is
 * hidden while the UI has the key catcher, leaving the screen to SDL's own
 * touch-to-cursor handling for menu clicks.
 */
public class Zeq2TouchControls extends View implements Runnable {
    private static final int STICK_POINTER = -1;

    private static final class Button {
        final String label;
        final String down;
        final String up;
        final float x;
        final float y;
        boolean pressed;

        Button(String label, String command, float x, float y) {
            this.label = label;
            this.down = "+" + command + "\n";
            this.up = "-" + command + "\n";
            this.x = x;
            this.y = y;
        }
    }

    private final Button[] buttons = new Button[]{
            new Button("FIRE", "attack", 0.80f, 0.72f),
            new Button("KI", "button10", 0.91f, 0.60f),
            new Button("UP", "moveup", 0.80f, 0.50f),
            new Button("DOWN", "movedown", 0.91f, 0.83f),
            new Button("LOCK", "button3", 0.67f, 0.42f),
            new Button("MELEE", "button5", 0.60f, 0.57f),
            new Button("BLOCK", "button13", 0.68f, 0.84f),
            new Button("CHARGE", "button12", 0.56f, 0.72f),
            new Button("TRANS", "button9", 0.92f, 0.40f),
            new Button("MENU", "togglemenu", 0.96f, 0.94f)
    };

    private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final SparseArray<Button> pointerButtons = new SparseArray<>();
    private final SparseArray<String> pointerDirections = new SparseArray<>();
    private int lookPointer = -1;
    private int stickPointerId = -1;
    private float lookX, lookY;
    private float stickX = -1f, stickY = -1f;
    private float knobX, knobY;
    private float radius;
    private boolean menuVisible;

    public Zeq2TouchControls(Context context) {
        super(context);
        setWillNotDraw(false);
        postDelayed(this, 150);
    }

    public void releaseAll() {
        for (int i = 0; i < buttons.length; i++) {
            if (buttons[i].pressed) {
                SDLActivity.zeq2Command(buttons[i].up);
                buttons[i].pressed = false;
            }
        }
        for (int i = 0; i < pointerDirections.size(); i++) {
            String direction = pointerDirections.valueAt(i);
            if (direction != null) {
                SDLActivity.zeq2Command("-" + direction + "\n");
            }
        }
        pointerDirections.clear();
        pointerButtons.clear();
        lookPointer = -1;
        stickPointerId = -1;
        stickX = -1f;
        stickY = -1f;
        invalidate();
    }

    @Override
    public void run() {
        boolean inMenu;
        try {
            inMenu = SDLActivity.zeq2InMenu();
        } catch (UnsatisfiedLinkError e) {
            inMenu = false;
        }
        if (inMenu != menuVisible) {
            if (inMenu) {
                releaseAll();
            }
            menuVisible = inMenu;
            setVisibility(inMenu ? GONE : VISIBLE);
        }
        postDelayed(this, 150);
    }

    private float buttonRadius() {
        return Math.max(30f, Math.min(getWidth(), getHeight()) * 0.055f);
    }

    private Button hitButton(float x, float y) {
        float r = buttonRadius() * 1.25f;
        for (Button button : buttons) {
            float dx = x - button.x * getWidth();
            float dy = y - button.y * getHeight();
            if (dx * dx + dy * dy <= r * r) {
                return button;
            }
        }
        return null;
    }

    private String directionFor(float dx, float dy) {
        float dead = radius * 0.30f;
        if (Math.abs(dx) < dead && Math.abs(dy) < dead) {
            return null;
        }
        boolean up = dy < -dead;
        boolean down = dy > dead;
        boolean left = dx < -dead;
        boolean right = dx > dead;
        if (up && left) return "forward+moveleft";
        if (up && right) return "forward+moveright";
        if (down && left) return "back+moveleft";
        if (down && right) return "back+moveright";
        if (up) return "forward";
        if (down) return "back";
        if (left) return "moveleft";
        if (right) return "moveright";
        return null;
    }

    private void sendDirection(int pointerId, String direction) {
        String old = pointerDirections.get(pointerId);
        if (old == null && direction == null) {
            return;
        }
        if (old != null) {
            String[] parts = old.split("\\+");
            for (String part : parts) {
                SDLActivity.zeq2Command("-" + part + "\n");
            }
        }
        pointerDirections.remove(pointerId);
        if (direction != null) {
            String[] parts = direction.split("\\+");
            for (String part : parts) {
                SDLActivity.zeq2Command("+" + part + "\n");
            }
            pointerDirections.put(pointerId, direction);
        }
    }

    @Override
    public boolean onTouchEvent(MotionEvent event) {
        int action = event.getActionMasked();
        int index = event.getActionIndex();
        int id = event.getPointerId(index);
        float x = event.getX(index);
        float y = event.getY(index);

        if (action == MotionEvent.ACTION_DOWN || action == MotionEvent.ACTION_POINTER_DOWN) {
            Button button = hitButton(x, y);
            if (button != null) {
                pointerButtons.put(id, button);
                button.pressed = true;
                if ("togglemenu".equals(button.down.trim())) {
                    SDLActivity.zeq2Command(button.down);
                    button.pressed = false;
                    pointerButtons.remove(id);
                } else {
                    SDLActivity.zeq2Command(button.down);
                }
                invalidate();
                return true;
            }
            if (x < getWidth() * 0.42f && y > getHeight() * 0.40f && stickX < 0f) {
                stickX = x;
                stickY = y;
                knobX = x;
                knobY = y;
                stickPointerId = id;
                pointerDirections.put(STICK_POINTER, null);
            } else if (x >= getWidth() * 0.42f) {
                lookPointer = id;
                lookX = x;
                lookY = y;
            }
            return true;
        }

        if (action == MotionEvent.ACTION_MOVE) {
            for (int i = 0; i < event.getPointerCount(); i++) {
                int pid = event.getPointerId(i);
                float px = event.getX(i);
                float py = event.getY(i);
                Button button = pointerButtons.get(pid);
                if (button != null) {
                    continue;
                }
                if (pid == lookPointer) {
                    int dx = Math.round(px - lookX);
                    int dy = Math.round(py - lookY);
                    if (dx != 0 || dy != 0) {
                        SDLActivity.zeq2Look(dx, dy);
                    }
                    lookX = px;
                    lookY = py;
                } else if (pid == stickPointerId && stickX >= 0f) {
                    knobX = px;
                    knobY = py;
                    sendDirection(STICK_POINTER, directionFor(px - stickX, py - stickY));
                    invalidate();
                }
            }
            return true;
        }

        if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_POINTER_UP
                || action == MotionEvent.ACTION_CANCEL) {
            Button button = pointerButtons.get(id);
            if (button != null) {
                if (button.pressed) {
                    SDLActivity.zeq2Command(button.up);
                }
                button.pressed = false;
                pointerButtons.remove(id);
            }
            if (lookPointer == id) {
                lookPointer = -1;
            }
            if (id == stickPointerId && stickX >= 0f) {
                sendDirection(STICK_POINTER, null);
                stickX = -1f;
                stickY = -1f;
                knobX = -1f;
                knobY = -1f;
                stickPointerId = -1;
            }
            invalidate();
            return true;
        }

        return super.onTouchEvent(event);
    }

    @Override
    protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        float w = getWidth();
        float h = getHeight();
        if (w <= 0 || h <= 0) {
            return;
        }
        radius = Math.max(60f, Math.min(w, h) * 0.11f);
        float baseX = w * 0.18f;
        float baseY = h * 0.78f;

        paint.setStyle(Paint.Style.STROKE);
        paint.setStrokeWidth(4f);
        paint.setColor(Color.argb(120, 255, 255, 255));
        canvas.drawCircle(baseX, baseY, radius, paint);
        paint.setStyle(Paint.Style.FILL);
        paint.setColor(Color.argb(90, 255, 255, 255));
        float kx = stickX >= 0f ? knobX : baseX;
        float ky = stickY >= 0f ? knobY : baseY;
        canvas.drawCircle(kx, ky, radius * 0.36f, paint);

        float r = buttonRadius();
        for (Button button : buttons) {
            float bx = button.x * w;
            float by = button.y * h;
            paint.setStyle(Paint.Style.FILL);
            paint.setColor(button.pressed ? Color.argb(190, 244, 197, 66)
                    : Color.argb(85, 255, 255, 255));
            canvas.drawCircle(bx, by, r, paint);
            paint.setStyle(Paint.Style.STROKE);
            paint.setColor(Color.argb(160, 255, 255, 255));
            canvas.drawCircle(bx, by, r, paint);
            paint.setStyle(Paint.Style.FILL);
            paint.setColor(Color.WHITE);
            paint.setTextAlign(Paint.Align.CENTER);
            paint.setTextSize(Math.max(18f, r * 0.48f));
            canvas.drawText(button.label, bx, by + paint.getTextSize() * 0.35f, paint);
        }
    }
}
