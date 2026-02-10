// App-wide constants for BeamDrop

/// Chunk size for file transfer (32KB)
/// Optimal for WebRTC data channels to prevent memory overflow
const int kChunkSize = 32768; // 32 KB

/// PeerJS server configuration
const String kPeerHost = '0.peerjs.com';
const int kPeerPort = 443;
const String kPeerPath = '/';
const bool kPeerSecure = true;

/// File transfer settings
const int kMaxRetries = 3;
const Duration kChunkDelay = Duration(milliseconds: 1);
const Duration kConnectionTimeout = Duration(seconds: 30);

/// UI Constants
const String kAppName = 'BeamDrop';
const int kConnectionIdLength = 6;

/// Android Gallery paths
const String kAndroidVideoPath = 'Movies/BeamDrop';
const String kAndroidImagePath = 'Pictures/BeamDrop';

/// Temporary file prefix
const String kTempFilePrefix = 'beamdrop_transfer_';
