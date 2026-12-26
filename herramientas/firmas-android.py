import os, re, shutil
import sys
# Firmas mínimas de Android para revisar que el código compila sin tener el SDK. No reemplaza la compilación real.
R=sys.argv[1] if len(sys.argv)>1 else '/tmp/stubs'; shutil.rmtree(R,1)
# "paquete.Clase[$Interna] [modificador] [extends X]" + miembros
S='''
android.content.Context|abstract class|Object getSystemService(String n);SharedPreferences getSharedPreferences(String n,int m);java.io.File getFilesDir();java.io.File getCacheDir();java.io.File[] getExternalFilesDirs(String t);android.content.res.Resources getResources();android.content.pm.PackageManager getPackageManager();String getPackageName();void startActivity(Intent i);Object startService(Intent i);Object startForegroundService(Intent i);Intent registerReceiver(BroadcastReceiver r,IntentFilter f);ContentResolver getContentResolver();android.content.res.AssetManager getAssets();android.content.pm.ApplicationInfo getApplicationInfo();int checkSelfPermission(String p)|UI_MODE_SERVICE:String;ACTIVITY_SERVICE:String;INPUT_SERVICE:String;NOTIFICATION_SERVICE:String;POWER_SERVICE:String;MODE_PRIVATE:int
android.app.Activity|class extends android.content.Context|protected void onCreate(android.os.Bundle b);protected void onPause();protected void onResume();protected void onStop();protected void onDestroy();void onWindowFocusChanged(boolean f);android.content.Intent getIntent();void finish();boolean isFinishing();boolean isDestroyed();void setResult(int r,android.content.Intent i);android.view.Window getWindow();void setContentView(android.view.View v);void runOnUiThread(Runnable r);void setRequestedOrientation(int o);void setVolumeControlStream(int s);boolean dispatchKeyEvent(android.view.KeyEvent e);boolean dispatchGenericMotionEvent(android.view.MotionEvent e);void startActivityForResult(android.content.Intent i,int q);protected void onActivityResult(int q,int r,android.content.Intent d);void requestPermissions(String[] p,int q);void onRequestPermissionsResult(int q,String[] p,int[] r)|RESULT_OK:int
android.app.UiModeManager|class|int getCurrentModeType()|
android.app.ActivityManager|class|void getMemoryInfo(MemoryInfo m);boolean isLowRamDevice()|@public static class MemoryInfo{public long totalMem;}
android.app.AlertDialog|class|void show();void setOnDismissListener(android.content.DialogInterface.OnDismissListener l);android.view.Window getWindow()|@public static class Builder{public Builder(android.content.Context c){} public Builder setTitle(CharSequence s){return this;} public Builder setMessage(CharSequence s){return this;} public Builder setView(android.view.View v){return this;} public Builder setItems(CharSequence[] s,android.content.DialogInterface.OnClickListener l){return this;} public Builder setPositiveButton(CharSequence s,android.content.DialogInterface.OnClickListener l){return this;} public Builder setNegativeButton(CharSequence s,android.content.DialogInterface.OnClickListener l){return this;} public AlertDialog create(){return null;} public AlertDialog show(){return null;}}
android.content.DialogInterface|interface||@public interface OnClickListener{void onClick(DialogInterface d,int k);} public interface OnDismissListener{void onDismiss(DialogInterface d);}
android.content.BroadcastReceiver|abstract class|abstract void onReceive(Context c,Intent i)|
android.content.IntentSender|class||
android.app.PendingIntent|class|static PendingIntent getActivity(android.content.Context c,int r,android.content.Intent i,int f);static PendingIntent getService(android.content.Context c,int r,android.content.Intent i,int f);static PendingIntent getBroadcast(android.content.Context c,int r,android.content.Intent i,int f);android.content.IntentSender getIntentSender()|FLAG_UPDATE_CURRENT:int;FLAG_MUTABLE:int;FLAG_IMMUTABLE:int
android.content.pm.PackageInfo|class|long getLongVersionCode()|@public int versionCode;public String versionName,packageName;
android.content.pm.PackageInstaller|class|int createSession(SessionParams p) throws java.io.IOException;Session openSession(int i) throws java.io.IOException|EXTRA_STATUS:String;STATUS_FAILURE:int;STATUS_PENDING_USER_ACTION:int;STATUS_SUCCESS:int;STATUS_FAILURE_ABORTED:int;STATUS_FAILURE_STORAGE:int;STATUS_FAILURE_CONFLICT:int;@public static class SessionParams{public static final int MODE_FULL_INSTALL=1,USER_ACTION_NOT_REQUIRED=2;public SessionParams(int m){} public void setAppPackageName(String s){} public void setSize(long n){} public void setRequireUserAction(int a){}} public static class Session implements java.io.Closeable{public java.io.OutputStream openWrite(String n,long o,long l) throws java.io.IOException{return null;} public void fsync(java.io.OutputStream o) throws java.io.IOException{} public void commit(android.content.IntentSender s){} public void abandon(){} public void close(){}}
android.widget.Toast|class|static Toast makeText(android.content.Context c,CharSequence s,int d);void show()|LENGTH_LONG:int
android.provider.Settings|class||ACTION_MANAGE_UNKNOWN_APP_SOURCES:String
android.content.IntentFilter|class|new(String a)|
android.content.ActivityNotFoundException|class extends RuntimeException||
android.content.SharedPreferences|interface|String getString(String k,String d);boolean getBoolean(String k,boolean d);long getLong(String k,long d);boolean contains(String k);Editor edit()|@public interface Editor{Editor putString(String k,String v);Editor putBoolean(String k,boolean v);Editor putLong(String k,long v);Editor remove(String k);boolean commit();void apply();}
android.content.ClipData|class|int getItemCount();Item getItemAt(int i)|@public static class Item{public android.net.Uri getUri(){return null;}}
android.content.ContentResolver|class|void takePersistableUriPermission(android.net.Uri u,int f);java.io.InputStream openInputStream(android.net.Uri u) throws java.io.FileNotFoundException;android.database.Cursor query(android.net.Uri u,String[] p,String s,String[] a,String o)|
android.content.Intent|class|new();new(String a);new(Context c,Class<?> k);new(String a,android.net.Uri u);Intent addFlags(int f);Intent setAction(String a);String getAction();int getIntExtra(String k,int d);<T> T getParcelableExtra(String k);Intent addCategory(String c);Intent setType(String t);Intent putExtra(String k,String v);Intent putExtra(String k,boolean v);Intent putExtra(String k,float v);Intent putExtra(String k,int[] v);String getStringExtra(String k);Intent putStringArrayListExtra(String k,java.util.ArrayList<String> v);java.util.ArrayList<String> getStringArrayListExtra(String k);void removeExtra(String k);boolean getBooleanExtra(String k,boolean d);float getFloatExtra(String k,float d);int[] getIntArrayExtra(String k);ClipData getClipData();android.net.Uri getData()|ACTION_BATTERY_CHANGED:String;ACTION_VIEW:String;ACTION_OPEN_DOCUMENT:String;CATEGORY_OPENABLE:String;EXTRA_ALLOW_MULTIPLE:String;EXTRA_INTENT:String;FLAG_ACTIVITY_NEW_TASK:int;FLAG_GRANT_READ_URI_PERMISSION:int;FLAG_GRANT_PERSISTABLE_URI_PERMISSION:int
android.content.pm.PackageManager|class|boolean hasSystemFeature(String s);PackageInfo getPackageInfo(String p,int f) throws NameNotFoundException;PackageInfo getPackageArchiveInfo(String p,int f);PackageInstaller getPackageInstaller();boolean canRequestPackageInstalls()|PERMISSION_GRANTED:int;@public static class NameNotFoundException extends Exception{}
android.content.pm.ApplicationInfo|class||@public String nativeLibraryDir;
android.content.pm.ActivityInfo|class||SCREEN_ORIENTATION_SENSOR_LANDSCAPE:int;SCREEN_ORIENTATION_LOCKED:int;SCREEN_ORIENTATION_FULL_USER:int;SCREEN_ORIENTATION_SENSOR_PORTRAIT:int
android.content.res.Configuration|class||UI_MODE_TYPE_TELEVISION:int;ORIENTATION_PORTRAIT:int;@public int orientation;
android.content.res.Resources|class|android.util.DisplayMetrics getDisplayMetrics();Configuration getConfiguration()|
android.content.res.AssetManager|class|java.io.InputStream open(String n) throws java.io.IOException|
android.util.DisplayMetrics|class||@public float density;
android.util.LruCache|class<K,V>|new(int m);V get(K k);V put(K k,V v);void evictAll();protected int sizeOf(K k,V v)|
android.database.Cursor|interface extends java.io.Closeable|boolean moveToFirst();String getString(int i);void close()|
android.net.Uri|class|static Uri parse(String s);String getLastPathSegment()|
android.provider.OpenableColumns|interface||DISPLAY_NAME:String
android.text.InputType|interface||TYPE_CLASS_TEXT:int;TYPE_TEXT_VARIATION_PASSWORD:int
android.Manifest|class||@public static class permission{public static final String READ_EXTERNAL_STORAGE="";}
android.R|class||@public static class layout{public static final int simple_spinner_dropdown_item=1;} public static class drawable{public static final int stat_sys_upload=1,ic_menu_close_clear_cancel=2;}
cl.smartboxconnect.retro.R|class||@public static class drawable{public static final int boxi=1;}
android.os.Bundle|class||
android.os.Build|class||@public static class VERSION{public static final int SDK_INT=(int)System.nanoTime();}
android.os.BatteryManager|class||EXTRA_PRESENT:String
android.os.IBinder|interface||
android.os.PowerManager|class|WakeLock newWakeLock(int l,String t)|PARTIAL_WAKE_LOCK:int;@public static class WakeLock{public void acquire(long t){} public boolean isHeld(){return true;} public void release(){}}
android.app.Service|abstract class extends android.content.Context|abstract android.os.IBinder onBind(android.content.Intent i);void onCreate();void onDestroy();int onStartCommand(android.content.Intent i,int f,int d);void onTimeout(int a,int b);void startForeground(int i,Notification n);void startForeground(int i,Notification n,int t);void stopForeground(int f);void stopSelf()|START_NOT_STICKY:int;STOP_FOREGROUND_REMOVE:int
android.app.NotificationChannel|class|new(String i,CharSequence n,int p)|
android.app.NotificationManager|class|void createNotificationChannel(NotificationChannel c);void notify(int i,Notification n)|IMPORTANCE_LOW:int
android.app.Notification|class||@public static class Style{} public static class BigTextStyle extends Style{public BigTextStyle bigText(CharSequence s){return this;}} public static class Builder{public Builder(android.content.Context c){} public Builder(android.content.Context c,String s){} public Builder setSmallIcon(int i){return this;} public Builder setContentTitle(CharSequence s){return this;} public Builder setContentText(CharSequence s){return this;} public Builder setStyle(Style s){return this;} public Builder setOngoing(boolean b){return this;} public Builder setAutoCancel(boolean b){return this;} public Builder setContentIntent(PendingIntent p){return this;} public Builder setProgress(int a,int b,boolean c){return this;} public Builder addAction(int i,CharSequence s,PendingIntent p){return this;} public Notification build(){return null;}}
android.content.pm.ServiceInfo|class||FOREGROUND_SERVICE_TYPE_DATA_SYNC:int
android.os.Looper|class|static Looper getMainLooper()|
android.os.Handler|class|new(Looper l);boolean post(Runnable r);boolean postDelayed(Runnable r,long d)|
android.os.SystemClock|class|static long uptimeMillis();static long elapsedRealtime()|
android.os.Environment|class|static java.io.File getExternalStoragePublicDirectory(String s)|@public static String DIRECTORY_DOWNLOADS;
android.os.Process|class|static boolean is64Bit();static void setThreadPriority(int p);static void killProcess(int p);static int myPid()|THREAD_PRIORITY_URGENT_DISPLAY:int
android.hardware.input.InputManager|class|void registerInputDeviceListener(InputDeviceListener l,android.os.Handler h);void unregisterInputDeviceListener(InputDeviceListener l)|@public interface InputDeviceListener{void onInputDeviceAdded(int i);void onInputDeviceRemoved(int i);void onInputDeviceChanged(int i);}
android.view.InputDevice|class|static int[] getDeviceIds();static InputDevice getDevice(int i);boolean isVirtual();int getSources();int getId();boolean[] hasKeys(int... k);MotionRange getMotionRange(int a)|SOURCE_GAMEPAD:int;SOURCE_JOYSTICK:int;@public static class MotionRange{}
android.view.KeyEvent|class|int getKeyCode();int getAction();int getRepeatCount();InputDevice getDevice()|ACTION_DOWN:int=0;ACTION_UP:int=1;KEYS
android.view.MotionEvent|class|int getActionMasked();int getActionIndex();int getPointerCount();int getPointerId(int i);float getX();float getY();float getX(int i);float getY(int i);float getAxisValue(int a);int getSource();InputDevice getDevice()|ACTION_DOWN:int;ACTION_UP:int;ACTION_MOVE:int;ACTION_CANCEL:int;ACTION_POINTER_DOWN:int;ACTION_POINTER_UP:int;AXIS_X:int;AXIS_Y:int;AXIS_HAT_X:int;AXIS_HAT_Y:int;AXIS_LTRIGGER:int;AXIS_RTRIGGER:int;AXIS_BRAKE:int;AXIS_GAS:int
android.view.Surface|class||
android.view.SurfaceHolder|interface|void addCallback(Callback c);Surface getSurface()|@public interface Callback{void surfaceCreated(SurfaceHolder h);void surfaceChanged(SurfaceHolder h,int f,int w,int i);void surfaceDestroyed(SurfaceHolder h);}
android.view.SurfaceView|class extends View|new(android.content.Context c);SurfaceHolder getHolder()|
android.view.Window|class|void addFlags(int f);View getDecorView();WindowManager.LayoutParams getAttributes();void setAttributes(WindowManager.LayoutParams p);void setSoftInputMode(int m)|
android.view.WindowManager|interface||@public static class LayoutParams{public static final int FLAG_KEEP_SCREEN_ON=1,LAYOUT_IN_DISPLAY_CUTOUT_MODE_SHORT_EDGES=1,SOFT_INPUT_STATE_VISIBLE=4;public int layoutInDisplayCutoutMode;}
android.view.Gravity|class||TOP:int;LEFT:int;CENTER_VERTICAL:int
android.view.HapticFeedbackConstants|class||VIRTUAL_KEY:int
android.view.View|class|new(android.content.Context c);int getWidth();int getHeight();android.content.Context getContext();android.content.res.Resources getResources();void invalidate();void postInvalidate();void postInvalidateDelayed(long d);void postInvalidateOnAnimation();boolean post(Runnable r);boolean requestFocus();void setFocusable(boolean f);void setFocusableInTouchMode(boolean f);protected void onSizeChanged(int w,int h,int a,int b);protected void onDraw(android.graphics.Canvas c);boolean onTouchEvent(MotionEvent e);boolean performHapticFeedback(int k);void setSystemUiVisibility(int f);ViewGroup.LayoutParams getLayoutParams();void setLayoutParams(ViewGroup.LayoutParams p);void setBackgroundColor(int c);void setBackground(android.graphics.drawable.Drawable d);void setPadding(int a,int b,int c,int d);void setEnabled(boolean b);void setVisibility(int v);void setFitsSystemWindows(boolean b);void setSaveEnabled(boolean b);void setImportantForAutofill(int v);void setOnClickListener(OnClickListener l)|IMPORTANT_FOR_AUTOFILL_NO_EXCLUDE_DESCENDANTS:int;VISIBLE:int;GONE:int;SYSTEM_UI_FLAG_LAYOUT_STABLE:int;SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN:int;SYSTEM_UI_FLAG_LAYOUT_HIDE_NAVIGATION:int;SYSTEM_UI_FLAG_FULLSCREEN:int;SYSTEM_UI_FLAG_HIDE_NAVIGATION:int;SYSTEM_UI_FLAG_IMMERSIVE_STICKY:int;@public interface OnClickListener{void onClick(View v);}
android.view.ViewGroup|class extends View|new(android.content.Context c);void addView(View v);void addView(View v,LayoutParams p);void removeAllViews()|@public static class LayoutParams{public int width,height;} public static class MarginLayoutParams extends LayoutParams{public int leftMargin,topMargin;}
android.widget.FrameLayout|class extends android.view.ViewGroup|new(android.content.Context c)|@public static class LayoutParams extends android.view.ViewGroup.MarginLayoutParams{public int gravity;public LayoutParams(int w,int h){}}
android.widget.LinearLayout|class extends android.view.ViewGroup|new(android.content.Context c);void setOrientation(int o)|VERTICAL:int;@public static class LayoutParams extends android.view.ViewGroup.MarginLayoutParams{public LayoutParams(int w,int h){}}
android.widget.ScrollView|class extends FrameLayout|new(android.content.Context c);void setFillViewport(boolean b)|
android.widget.TextView|class extends android.view.View|new(android.content.Context c);void setText(CharSequence s);CharSequence getText();void setTextSize(float s);void setTextColor(int c);void setSingleLine(boolean b);void setInputType(int t);void setHint(CharSequence s);void setHintTextColor(int c);void setGravity(int g);void setAllCaps(boolean b)|
android.widget.EditText|class extends TextView|new(android.content.Context c);android.text.Editable getText()|
android.text.Editable|interface extends CharSequence||
android.widget.Button|class extends TextView|new(android.content.Context c)|
android.widget.CompoundButton|class extends Button|new(android.content.Context c);void setChecked(boolean v);boolean isChecked();void setOnCheckedChangeListener(OnCheckedChangeListener l)|@public interface OnCheckedChangeListener{void onCheckedChanged(CompoundButton b,boolean c);}
android.widget.CheckBox|class extends CompoundButton|new(android.content.Context c)|
android.util.Base64|class|static byte[] decode(String s,int f);static String encodeToString(byte[] b,int f)|DEFAULT:int;NO_WRAP:int
android.widget.ArrayAdapter|class<T>|new(android.content.Context c,int r,java.util.List<T> l);android.view.View getView(int i,android.view.View v,android.view.ViewGroup g)|
android.widget.Spinner|class extends android.view.ViewGroup|new(android.content.Context c);void setAdapter(ArrayAdapter a);void setSelection(int i);void setPopupBackgroundDrawable(android.graphics.drawable.Drawable d);int getSelectedItemPosition();Object getSelectedItem()|
android.graphics.drawable.Drawable|class||
android.graphics.drawable.GradientDrawable|class extends Drawable|void setColor(int c);void setCornerRadius(float r);void setStroke(int w,int c)|
android.graphics.Color|class||BLACK:int
android.graphics.RectF|class|void set(float a,float b,float c,float d)|
android.graphics.Rect|class||
android.graphics.Matrix|class|void setScale(float x,float y);boolean postTranslate(float x,float y)|
android.graphics.Shader|class|void setLocalMatrix(Matrix m)|@public enum TileMode{CLAMP}
android.graphics.LinearGradient|class extends Shader|new(float a,float b,float c,float d,int e,int f,Shader.TileMode t)|
android.graphics.BitmapShader|class extends Shader|new(Bitmap b,Shader.TileMode x,Shader.TileMode y)|
android.graphics.Typeface|class|static Typeface create(String s,int i)|NORMAL:int
android.graphics.Bitmap|class|int getWidth();int getHeight();int getByteCount();static Bitmap createBitmap(int w,int h,Config c);boolean compress(CompressFormat f,int q,java.io.OutputStream o)|@public enum Config{RGB_565,ARGB_8888} public enum CompressFormat{JPEG}
android.graphics.BitmapFactory|class|static Bitmap decodeResource(android.content.res.Resources r,int i);static Bitmap decodeFile(String p,Options o)|@public static class Options{public boolean inJustDecodeBounds;public int outWidth,inSampleSize;public Bitmap.Config inPreferredConfig;}
android.graphics.Paint|class|new();new(int f);Shader setShader(Shader s);void setStyle(Style s);void setColor(int c);void setAntiAlias(boolean b);void setStrokeWidth(float w);Typeface setTypeface(Typeface t);void setTextSize(float t);void setTextAlign(Align a);float measureText(String s)|ANTI_ALIAS_FLAG:int;FILTER_BITMAP_FLAG:int;@public enum Style{FILL,STROKE} public enum Align{LEFT,CENTER,RIGHT}
android.graphics.Canvas|class|new(Bitmap b);int save();void restore();void scale(float x,float y);void translate(float x,float y);boolean clipRect(float a,float b,float c,float d);void drawRect(float a,float b,float c,float d,Paint p);void drawRect(RectF r,Paint p);void drawRoundRect(RectF r,float x,float y,Paint p);void drawCircle(float x,float y,float r,Paint p);void drawText(String s,float x,float y,Paint p);void drawBitmap(Bitmap b,Rect s,RectF d,Paint p)|
android.media.AudioManager|class||STREAM_MUSIC:int;AUDIO_SESSION_ID_GENERATE:int
android.media.AudioAttributes|class||USAGE_GAME:int;CONTENT_TYPE_MUSIC:int;@public static class Builder{public Builder setUsage(int u){return this;}public Builder setContentType(int u){return this;}public AudioAttributes build(){return null;}}
android.media.AudioFormat|class||CHANNEL_OUT_STEREO:int;ENCODING_PCM_16BIT:int;@public static class Builder{public Builder setSampleRate(int u){return this;}public Builder setEncoding(int u){return this;}public Builder setChannelMask(int u){return this;}public AudioFormat build(){return null;}}
android.media.AudioTrack|class|new(AudioAttributes a,AudioFormat f,int b,int m,int s);static int getMinBufferSize(int h,int c,int e);void play();void pause();void flush();void release();int getState();int write(java.nio.ByteBuffer b,int n,int m)|MODE_STREAM:int;STATE_INITIALIZED:int;WRITE_NON_BLOCKING:int
'''
K='BUTTON_A BUTTON_B BUTTON_X BUTTON_Y BUTTON_L1 BUTTON_R1 BUTTON_SELECT BUTTON_START BUTTON_1 BUTTON_L2 BUTTON_R2 BUTTON_MODE DPAD_UP DPAD_DOWN DPAD_LEFT DPAD_RIGHT DPAD_CENTER ENTER BACK MENU ESCAPE'.split()
for l in S.strip().split('\n'):
    q,k,m,c=l.split('|',3); p,n=q.rsplit('.',1); it='interface' in k; g=re.search(r'<.*?>',k); k=re.sub('<.*?>','',k); a,_,b=k.partition(' extends ')
    o=f'package {p};\npublic {a} {n}{g.group() if g else ""}{" extends "+b if b else ""} {{\n'
    if not it and 'new(' not in m: o+=f' public {n}(){{}}\n'
    elif not it and 'new()' not in m: o+=f' protected {n}(){{}}\n'
    for x in filter(None,m.split(';')):
        if x.startswith('new('): o+=f' public {n}{x[3:]}{{}}\n'; continue
        v='' if x.startswith('protected') or it else 'public '
        y=re.sub(r'^((protected|static|abstract) )*(<T> )?','',x); r=y.split()[0]; body=';' if it or x.startswith('abstract') else '{}' if r=='void' else '{return false;}' if r=='boolean' else '{return 0;}' if r in('int','long','float') else '{return null;}'
        o+=f' {v}{x}{body}\n'
    c=c.strip(); i=c.find('@'); resto=c[i+1:] if i>=0 else ''; c=c[:i] if i>=0 else c
    for j,x in enumerate(filter(None,c.split(';'))):
        if x=='KEYS': o+=''.join(f' public static final int KEYCODE_{z}={10+t};\n' for t,z in enumerate(K)); continue
        z,t=x.split(':'); t=t.split('=')[0]; o+=f' public static final {t} {z}={j if t=="int" else chr(34)*2};\n'
    o+=resto+'\n}\n'; d=f'{R}/{p.replace(".","/")}'; os.makedirs(d,exist_ok=True); open(f'{d}/{n}.java','w').write(o)

# Firmas de libarchive 1.1.6; solo para javac sin SDK. La lectura real se prueba en Android.
d=f'{R}/me/zhanghai/android/libarchive'; os.makedirs(d,exist_ok=True)
open(f'{d}/Archive.java','w').write('''package me.zhanghai.android.libarchive;
public class Archive {
 public static long readNew() throws java.io.IOException {return 0;}
 public static void readSupportFilterNone(long a) throws java.io.IOException {}
 public static void readSupportFormatRar(long a) throws java.io.IOException {}
 public static void readSupportFormatRar5(long a) throws java.io.IOException {}
 public static void readOpenFileName(long a,byte[] n,long b) throws java.io.IOException {}
 public static long readNextHeader(long a) throws java.io.IOException {return 0;}
 public static void readData(long a,java.nio.ByteBuffer b) throws java.io.IOException {}
 public static void readFree(long a) throws java.io.IOException {}
}
''')
open(f'{d}/ArchiveEntry.java','w').write('''package me.zhanghai.android.libarchive;
public class ArchiveEntry {
 public static final int AE_IFREG=0100000;
 public static int filetype(long e) {return 0;}
 public static long size(long e) {return 0;}
 public static String pathnameUtf8(long e) {return null;}
 public static byte[] pathname(long e) {return null;}
}
''')

# Firmas de org.json incluidas por Android; la compilación Gradle usa las clases reales.
d=f'{R}/org/json'; os.makedirs(d,exist_ok=True)
open(f'{d}/JSONException.java','w').write('''package org.json; public class JSONException extends Exception { public JSONException(String s){super(s);} }''')
open(f'{d}/JSONObject.java','w').write('''package org.json;
public class JSONObject {
 public JSONObject(){}
 public JSONObject(String s) throws JSONException{}
 public String getString(String k) throws JSONException{return null;}
 public long getLong(String k) throws JSONException{return 0;}
 public JSONArray getJSONArray(String k) throws JSONException{return null;}
 public JSONObject put(String k,Object v) throws JSONException{return this;}
 public boolean getBoolean(String k) throws JSONException{return false;}
 public JSONObject optJSONObject(String k){return null;}
 public JSONArray optJSONArray(String k){return null;}
 public String optString(String k){return "";}
}''')
open(f'{d}/JSONArray.java','w').write('''package org.json;
public class JSONArray {
 public JSONArray(){}
 public JSONArray(String s) throws JSONException{}
 public JSONArray(java.util.Collection<?> c){}
 public int length(){return 0;}
 public JSONObject getJSONObject(int i) throws JSONException{return null;}
 public JSONObject optJSONObject(int i){return null;}
 public String getString(int i) throws JSONException{return null;}
 public JSONArray put(Object v){return this;}
}''')
