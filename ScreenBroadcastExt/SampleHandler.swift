import ReplayKit
import WebRTC


class SampleHandler: RPBroadcastSampleHandler {
private var connection: RTCPeerConnection?
private var factory: RTCPeerConnectionFactory!
private var videoSource: RTCVideoSource?


override func broadcastStarted(withSetupInfo setupInfo: [String : NSObject]?) {
factory = RTCPeerConnectionFactory()
videoSource = factory.videoSource()
}


override func processSampleBuffer(_ sampleBuffer: CMSampleBuffer, with type: RPSampleBufferType) {
guard type == .video else { return }
guard let pixelBuffer = CMSampleBufferGetImageBuffer(sampleBuffer) else { return }


let rtcPixelBuffer = RTCCVPixelBuffer(pixelBuffer: pixelBuffer)
let timeStamp = CMTimeGetSeconds(CMSampleBufferGetPresentationTimeStamp(sampleBuffer))
let frame = RTCVideoFrame(buffer: rtcPixelBuffer, rotation: ._0, timeStampNs: Int64(timeStamp * 1_000_000_000))


videoSource?.capturer(nil, didCapture: frame)
}


override func broadcastFinished() {}
}