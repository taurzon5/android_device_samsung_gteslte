/*
 * Copyright (C) 2026 The Android Open Source Project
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

#ifndef android_hardware_gnss_V1_0_GnssCallbackLock_H_
#define android_hardware_gnss_V1_0_GnssCallbackLock_H_

#include <cstddef>
#include <mutex>

#include <utils/StrongPointer.h>

namespace android {
namespace hardware {
namespace gnss {
namespace V1_0 {
namespace implementation {

/*
 * The legacy HAL calls the callbacks on its own threads, while the framework can replace them at
 * any time through setCallback(): Android 11 initializes the HAL twice at boot (init, cleanup,
 * init) and again after every HAL restart. A static sp<> read on one thread while another thread
 * replaces it can drop the last reference to the old callback proxy in the middle of a call
 * (SIGSEGV in RefBase::incStrong()/decStrong() under BpHwAGnssRilCallback::requestSetIdCb() when
 * the GPS daemon asked for the set ID during the second init).
 *
 * Read the callbacks with loadCallback(): a strong reference taken under the lock, held for the
 * whole call. Replace them with storeCallback(), which drops the old reference outside the lock.
 */
inline std::mutex& callbackMutex() {
    static std::mutex mutex;
    return mutex;
}

template <class T>
sp<T> loadCallback(const sp<T>& callback) {
    std::lock_guard<std::mutex> lock(callbackMutex());
    return callback;
}

template <class T>
void storeCallback(sp<T>* callback, const sp<T>& value) {
    sp<T> old;
    {
        std::lock_guard<std::mutex> lock(callbackMutex());
        old = *callback;
        *callback = value;
    }
}

template <class T>
void storeCallback(sp<T>* callback, std::nullptr_t) {
    storeCallback(callback, sp<T>());
}

}  // namespace implementation
}  // namespace V1_0
}  // namespace gnss
}  // namespace hardware
}  // namespace android

#endif  // android_hardware_gnss_V1_0_GnssCallbackLock_H_
