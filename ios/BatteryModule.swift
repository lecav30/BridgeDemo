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
        let level = UIDevice.current.batteryLevel
        resolve(level)
    }
}
