import UIKit
import WebRTC


class ViewController: UIViewController {
private var peerConnection: RTCPeerConnection?
private var factory: RTCPeerConnectionFactory!
private var videoView = RTCEAGLVideoView()


override func viewDidLoad() {
super.viewDidLoad()
view.backgroundColor = .black


factory = RTCPeerConnectionFactory()
setupVideoView()
startWebRTC()
}


func setupVideoView() {
videoView.frame = view.bounds
videoView.contentMode = .scaleAspectFit
view.addSubview(videoView)
}


func startWebRTC() {
let config = RTCConfiguration()
config.iceServers = [RTCIceServer(urlStrings: ["stun:stun.l.google.com:19302"])]


let constraints = RTCMediaConstraints(mandatoryConstraints: nil, optionalConstraints: nil)
peerConnection = factory.peerConnection(with: config, constraints: constraints, delegate: nil)
}
}