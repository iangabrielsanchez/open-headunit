package com.andrerinas.openheadunit.climate;

/** State push from the companion bridge app to Open Headunit (PoC). */
interface IClimateListener {
    /**
     * @param tempCenti   per-zone temperature in 0.01 C (index 0 = driver, 1 = passenger, -1 = n/a)
     * @param fanLevels   per-zone fan level (0..8)
     * @param airflow     per-zone airflow mode (0 face, 1 face+foot, 2 foot, 3 foot+screen, 4 screen, 5 screen+face, 6 all)
     * @param acOn        1 = AC on, 0 = off
     * @param defrostFront 1/0
     * @param defrostRear  1/0
     */
    void onClimateState(in int[] tempCenti, in int[] fanLevels, in int[] airflow,
                        int acOn, int defrostFront, int defrostRear);
}
