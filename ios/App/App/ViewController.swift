import UIKit
import Capacitor

/// Bridge view controller for KDP Print Toolkit. Registers the app-local
/// KdpBridgePlugin plugin before the page loads.
class ViewController: CAPBridgeViewController {
    override func capacitorDidLoad() {
        bridge?.registerPluginInstance(KdpBridgePlugin())
    }
}
