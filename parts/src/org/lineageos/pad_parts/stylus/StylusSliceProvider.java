/*
 * Copyright (C) 2024 The LineageOS Project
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

package org.lineageos.pad_parts.stylus;

import android.net.Uri;
import android.os.StrictMode;
import android.util.Log;

import androidx.slice.Slice;
import androidx.slice.SliceProvider;
import androidx.slice.builders.ListBuilder;

import org.lineageos.pad_parts.R;

public class StylusSliceProvider extends SliceProvider {

    private static final String TAG = "StylusSliceProvider";
    private static final boolean DEBUG = true;

    @Override
    public boolean onCreateSliceProvider() {
        return true;
    }

    @Override
    public Slice onBindSlice(Uri sliceUri) {
        if (DEBUG) Log.d(TAG, "onBindSlice: " + sliceUri);
        if (getContext() == null) {
            return null;
        }
        StrictMode.ThreadPolicy oldPolicy = StrictMode.allowThreadDiskReads();

        ListBuilder listBuilder = new ListBuilder(getContext(), sliceUri, ListBuilder.INFINITY);

        ListBuilder.RowBuilder hardwareVersionBuilder = createHardwareVersionBuilder();
        if (hardwareVersionBuilder != null) {
            listBuilder.addRow(hardwareVersionBuilder);
        }

        StrictMode.setThreadPolicy(oldPolicy);
        return listBuilder.build();
    }

    private ListBuilder.RowBuilder createHardwareVersionBuilder() {
        if (getContext() == null) {
            return null;
        }

        int hardwareVersion = StylusUtils.getStylusVersion();
        if (hardwareVersion == -1) {
            return null;
        }
        String versionName = getContext().getString(hardwareVersion == 1
                ? R.string.stylus_hardware_version_1 : R.string.stylus_hardware_version_2);

        return new ListBuilder.RowBuilder()
                .setTitle(getContext().getString(R.string.stylus_hardware_version_title))
                .setSubtitle(versionName);
    }
}
