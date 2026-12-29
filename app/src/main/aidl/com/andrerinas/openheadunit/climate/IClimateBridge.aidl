package com.andrerinas.openheadunit.climate;

import com.andrerinas.openheadunit.climate.IClimateListener;

/**
 * PoC bridge contract: a companion APK on the head unit exposes the vehicle's climate
 * state to Open Headunit, which would forward it to the phone as AA vehicle hardware.
 * Everything is primitive so it works on Android 5.1 (API 22).
 */
interface IClimateBridge {
    /** Bitmask: 1 = temperature, 2 = fan, 4 = airflow, 8 = ac on/off, 16 = defrost */
    int getCapabilities();

    /** Push the current state to the given listener and keep pushing on change. */
    void registerListener(IClimateListener listener);
    void unregisterListener(IClimateListener listener);
    void requestState();

    /** Setters called by Open Headunit when the phone requests a change. */
    void setTemperature(int zone, int tempCenti);
    void setFanSpeed(int zone, int level);
    void setAirflow(int zone, int mode);
    void setAcOn(boolean on);
    void setDefrost(int which, boolean on);
}
