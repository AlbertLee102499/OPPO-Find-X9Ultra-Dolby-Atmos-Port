package org.lunaris.dolby.audio;
import org.lunaris.dolby.DolbyConstants.DsParam;
/** 编译用：原 App 里的同名类（Kotlin），只列 SceneFix 用到的方法。setDapPortParameter、setDapPort 和没有参数的构造方法是 build_app.py 加进去的。 */
public final class DolbyAudioEffect {
public final void setDapParameter(DsParam p, int v, int profile) {}
public final void setDapParameter(DsParam p, boolean v, int profile) {}
public final void setDapParameter(DsParam p, int[] v, int profile) {}
public final void setDapPortParameter(DsParam p, int v, int profile, int port) {}
public final void setDapPort(int id, int v, int profile, int port) {}
public final int[] getDapParameter(DsParam p, int profile) { return null; }
public final int getDapParameterInt(DsParam p, int profile) { return 0; }
public DolbyAudioEffect(int priority, int session) {}
/** 没有连上杜比的空壳：调用任何方法都会出错，和连接断了以后一样 */
public DolbyAudioEffect() {}
public final boolean hasControl() { return true; }
public final void release() {}
public final int getProfile() { return 0; }
public final boolean getDsOn() { return true; }
public final void setDsOn(boolean on) {}
public final void resetProfileSpecificSettings(int profile) {}
}
