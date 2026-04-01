import Foundation
import React
import UIKit

@objc(BatteryModule)
class BatteryModule: NSObject {

    @objc
    func getBatteryLevel(
        _ resolve: RCTPromiseResolveBlock,
        rejecter reject: RCTPromiseRejectBlock
    ) {

        UIDevice.current.isBatteryMonitoringEnabled = true
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            let level = UIDevice.current.batteryLevel

            if level < 0 {
                reject("BATTERY_UNAVAILABLE", "Battery level is unavailable", nil)
            } else {
                resolve(level * 100)
            }
        }
    }
}
