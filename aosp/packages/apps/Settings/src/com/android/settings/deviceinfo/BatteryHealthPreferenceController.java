/*
 * Copyright (C) 2026 The LineageOS Project
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *      http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

package com.android.settings.deviceinfo;

import android.content.Context;

import com.android.settings.core.BasePreferenceController;

import java.io.BufferedReader;
import java.io.FileReader;
import java.io.IOException;

/**
 * Shows the battery's maximum capacity compared with new, from the Samsung fuel gauge
 * (batt_capacity_max is in tenths of a percent: 990 = 99.0%). Hidden when the node is missing.
 */
public class BatteryHealthPreferenceController extends BasePreferenceController {

    private static final String CAPACITY_MAX_PATH =
            "/sys/class/power_supply/battery/batt_capacity_max";

    public BatteryHealthPreferenceController(Context context, String preferenceKey) {
        super(context, preferenceKey);
    }

    private static int readCapacityMax() {
        try (BufferedReader reader = new BufferedReader(new FileReader(CAPACITY_MAX_PATH))) {
            final String line = reader.readLine();
            return line == null ? -1 : Integer.parseInt(line.trim());
        } catch (IOException | NumberFormatException e) {
            return -1;
        }
    }

    @Override
    public int getAvailabilityStatus() {
        return new java.io.File(CAPACITY_MAX_PATH).exists() ? AVAILABLE : UNSUPPORTED_ON_DEVICE;
    }

    @Override
    public CharSequence getSummary() {
        final int tenths = readCapacityMax();
        if (tenths <= 0) {
            return mContext.getString(com.android.settings.R.string.summary_placeholder);
        }
        return (tenths / 10) + "%";
    }
}
