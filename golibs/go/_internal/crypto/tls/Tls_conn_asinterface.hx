package go._internal.crypto.tls;
import go._internal.internal.cpu.Cpu;
import go._internal.errors.Errors;
import go._internal.internal.godebug.Godebug;
import go._internal.fmt.Fmt;
import go._internal.crypto.ecdsa.Ecdsa;
import go._internal.crypto.ed25519.Ed25519;
import go._internal.crypto.rsa.Rsa;
import go._internal.io.Io;
import go._internal.crypto.elliptic.Elliptic;
import go._internal.crypto.rc4.Rc4;
import go._internal.crypto.des.Des;
import go._internal.crypto.cipher.Cipher;
import go._internal.crypto.aes.Aes;
import go._internal.crypto.sha1.Sha1;
import go._internal.crypto.hmac.Hmac;
import go._internal.crypto.sha256.Sha256;
import go._internal.crypto.internal.boring.Boring;
import _internal.golangdotorg.x.crypto.chacha20poly1305.Chacha20poly1305;
import go._internal.container.list.List;
import go._internal.strconv.Strconv;
import go._internal.strings.Strings;
import go._internal.net.Net;
import go._internal.bytes.Bytes;
import go._internal.crypto.md5.Md5;
import go._internal.crypto.ecdh.Ecdh;
import go._internal.crypto.sha512.Sha512;
import go._internal.context.Context;
import go._internal.os.Os;
import go._internal.encoding.pem.Pem;
import go._internal.crypto.x509.X509;
import go._internal.runtime.Runtime;
import _internal.golangdotorg.x.crypto.hkdf.Hkdf;
import go._internal.crypto.rand.Rand;
import go._internal.time.Time;
import go._internal.crypto.subtle.Subtle;
import go._internal.encoding.binary.Binary;
import _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte;
class Conn_asInterface {
    @:keep
    public dynamic function _sessionState():{ var _0 : go.Ref<go._internal.crypto.tls.Tls_sessionstate.SessionState>; var _1 : go.Error; } return @:_0 __self__.value._sessionState();
    @:keep
    public dynamic function _quicWaitForSignal():go.Error return @:_0 __self__.value._quicWaitForSignal();
    @:keep
    public dynamic function _quicRejectedEarlyData():Void @:_0 __self__.value._quicRejectedEarlyData();
    @:keep
    public dynamic function _quicHandshakeComplete():Void @:_0 __self__.value._quicHandshakeComplete();
    @:keep
    public dynamic function _quicGetTransportParameters():{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:_0 __self__.value._quicGetTransportParameters();
    @:keep
    public dynamic function _quicSetTransportParameters(_params:go.Slice<go.GoUInt8>):Void @:_0 __self__.value._quicSetTransportParameters(_params);
    @:keep
    public dynamic function _quicWriteCryptoData(_level:go._internal.crypto.tls.Tls_quicencryptionlevel.QUICEncryptionLevel, _data:go.Slice<go.GoUInt8>):Void @:_0 __self__.value._quicWriteCryptoData(_level, _data);
    @:keep
    public dynamic function _quicSetWriteSecret(_level:go._internal.crypto.tls.Tls_quicencryptionlevel.QUICEncryptionLevel, _suite:go.GoUInt16, _secret:go.Slice<go.GoUInt8>):Void @:_0 __self__.value._quicSetWriteSecret(_level, _suite, _secret);
    @:keep
    public dynamic function _quicSetReadSecret(_level:go._internal.crypto.tls.Tls_quicencryptionlevel.QUICEncryptionLevel, _suite:go.GoUInt16, _secret:go.Slice<go.GoUInt8>):Void @:_0 __self__.value._quicSetReadSecret(_level, _suite, _secret);
    @:keep
    public dynamic function _quicReadHandshakeBytes(_n:go.GoInt):go.Error return @:_0 __self__.value._quicReadHandshakeBytes(_n);
    @:keep
    public dynamic function _sendSessionTicket(_earlyData:Bool):go.Error return @:_0 __self__.value._sendSessionTicket(_earlyData);
    @:keep
    public dynamic function _processCertsFromClient(_certificate:go._internal.crypto.tls.Tls_certificate.Certificate):go.Error return @:_0 __self__.value._processCertsFromClient(_certificate);
    @:keep
    public dynamic function _readClientHello(_ctx:go._internal.context.Context_context.Context):{ var _0 : go.Ref<go._internal.crypto.tls.Tls_t_clienthellomsg.T_clientHelloMsg>; var _1 : go.Error; } return @:_0 __self__.value._readClientHello(_ctx);
    @:keep
    public dynamic function _serverHandshake(_ctx:go._internal.context.Context_context.Context):go.Error return @:_0 __self__.value._serverHandshake(_ctx);
    @:keep
    public dynamic function _handleNewSessionTicket(_msg:go.Ref<go._internal.crypto.tls.Tls_t_newsessionticketmsgtls13.T_newSessionTicketMsgTLS13>):go.Error return @:_0 __self__.value._handleNewSessionTicket(_msg);
    @:keep
    public dynamic function _clientSessionCacheKey():go.GoString return @:_0 __self__.value._clientSessionCacheKey();
    @:keep
    public dynamic function _getClientCertificate(_cri:go.Ref<go._internal.crypto.tls.Tls_certificaterequestinfo.CertificateRequestInfo>):{ var _0 : go.Ref<go._internal.crypto.tls.Tls_certificate.Certificate>; var _1 : go.Error; } return @:_0 __self__.value._getClientCertificate(_cri);
    @:keep
    public dynamic function _verifyServerCertificate(_certificates:go.Slice<go.Slice<go.GoUInt8>>):go.Error return @:_0 __self__.value._verifyServerCertificate(_certificates);
    @:keep
    public dynamic function _pickTLSVersion(_serverHello:go.Ref<go._internal.crypto.tls.Tls_t_serverhellomsg.T_serverHelloMsg>):go.Error return @:_0 __self__.value._pickTLSVersion(_serverHello);
    @:keep
    public dynamic function _loadSession(_hello:go.Ref<go._internal.crypto.tls.Tls_t_clienthellomsg.T_clientHelloMsg>):{ var _0 : go.Ref<go._internal.crypto.tls.Tls_sessionstate.SessionState>; var _1 : go.Slice<go.GoUInt8>; var _2 : go.Slice<go.GoUInt8>; var _3 : go.Error; } return @:_0 __self__.value._loadSession(_hello);
    @:keep
    public dynamic function _clientHandshake(_ctx:go._internal.context.Context_context.Context):go.Error return @:_0 __self__.value._clientHandshake(_ctx);
    @:keep
    public dynamic function _makeClientHello():{ var _0 : go.Ref<go._internal.crypto.tls.Tls_t_clienthellomsg.T_clientHelloMsg>; var _1 : go.Ref<go._internal.crypto.ecdh.Ecdh_privatekey.PrivateKey>; var _2 : go.Error; } return @:_0 __self__.value._makeClientHello();
    @:keep
    public dynamic function verifyHostname(_host:go.GoString):go.Error return @:_0 __self__.value.verifyHostname(_host);
    @:keep
    public dynamic function oCSPResponse():go.Slice<go.GoUInt8> return @:_0 __self__.value.oCSPResponse();
    @:keep
    public dynamic function _connectionStateLocked():go._internal.crypto.tls.Tls_connectionstate.ConnectionState return @:_0 __self__.value._connectionStateLocked();
    @:keep
    public dynamic function connectionState():go._internal.crypto.tls.Tls_connectionstate.ConnectionState return @:_0 __self__.value.connectionState();
    @:keep
    public dynamic function _handshakeContext(_ctx:go._internal.context.Context_context.Context):go.Error return @:_0 __self__.value._handshakeContext(_ctx);
    @:keep
    public dynamic function handshakeContext(_ctx:go._internal.context.Context_context.Context):go.Error return @:_0 __self__.value.handshakeContext(_ctx);
    @:keep
    public dynamic function handshake():go.Error return @:_0 __self__.value.handshake();
    @:keep
    public dynamic function _closeNotify():go.Error return @:_0 __self__.value._closeNotify();
    @:keep
    public dynamic function closeWrite():go.Error return @:_0 __self__.value.closeWrite();
    @:keep
    public dynamic function close():go.Error return @:_0 __self__.value.close();
    @:keep
    public dynamic function read(_b:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.read(_b);
    @:keep
    public dynamic function _handleKeyUpdate(_keyUpdate:go.Ref<go._internal.crypto.tls.Tls_t_keyupdatemsg.T_keyUpdateMsg>):go.Error return @:_0 __self__.value._handleKeyUpdate(_keyUpdate);
    @:keep
    public dynamic function _handlePostHandshakeMessage():go.Error return @:_0 __self__.value._handlePostHandshakeMessage();
    @:keep
    public dynamic function _handleRenegotiation():go.Error return @:_0 __self__.value._handleRenegotiation();
    @:keep
    public dynamic function write(_b:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.write(_b);
    @:keep
    public dynamic function _unmarshalHandshakeMessage(_data:go.Slice<go.GoUInt8>, _transcript:go._internal.crypto.tls.Tls_t_transcripthash.T_transcriptHash):{ var _0 : go._internal.crypto.tls.Tls_t_handshakemessage.T_handshakeMessage; var _1 : go.Error; } return @:_0 __self__.value._unmarshalHandshakeMessage(_data, _transcript);
    @:keep
    public dynamic function _readHandshake(_transcript:go._internal.crypto.tls.Tls_t_transcripthash.T_transcriptHash):{ var _0 : go.AnyInterface; var _1 : go.Error; } return @:_0 __self__.value._readHandshake(_transcript);
    @:keep
    public dynamic function _readHandshakeBytes(_n:go.GoInt):go.Error return @:_0 __self__.value._readHandshakeBytes(_n);
    @:keep
    public dynamic function _writeChangeCipherRecord():go.Error return @:_0 __self__.value._writeChangeCipherRecord();
    @:keep
    public dynamic function _writeHandshakeRecord(_msg:go._internal.crypto.tls.Tls_t_handshakemessage.T_handshakeMessage, _transcript:go._internal.crypto.tls.Tls_t_transcripthash.T_transcriptHash):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value._writeHandshakeRecord(_msg, _transcript);
    @:keep
    public dynamic function _writeRecordLocked(_typ:go._internal.crypto.tls.Tls_t_recordtype.T_recordType, _data:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value._writeRecordLocked(_typ, _data);
    @:keep
    public dynamic function _flush():{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value._flush();
    @:keep
    public dynamic function _write(_data:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value._write(_data);
    @:keep
    public dynamic function _maxPayloadSizeForWrite(_typ:go._internal.crypto.tls.Tls_t_recordtype.T_recordType):go.GoInt return @:_0 __self__.value._maxPayloadSizeForWrite(_typ);
    @:keep
    public dynamic function _sendAlert(_err:go._internal.crypto.tls.Tls_t_alert.T_alert):go.Error return @:_0 __self__.value._sendAlert(_err);
    @:keep
    public dynamic function _sendAlertLocked(_err:go._internal.crypto.tls.Tls_t_alert.T_alert):go.Error return @:_0 __self__.value._sendAlertLocked(_err);
    @:keep
    public dynamic function _readFromUntil(_r:go._internal.io.Io_reader.Reader, _n:go.GoInt):go.Error return @:_0 __self__.value._readFromUntil(_r, _n);
    @:keep
    public dynamic function _retryReadRecord(_expectChangeCipherSpec:Bool):go.Error return @:_0 __self__.value._retryReadRecord(_expectChangeCipherSpec);
    @:keep
    public dynamic function _readRecordOrCCS(_expectChangeCipherSpec:Bool):go.Error return @:_0 __self__.value._readRecordOrCCS(_expectChangeCipherSpec);
    @:keep
    public dynamic function _readChangeCipherSpec():go.Error return @:_0 __self__.value._readChangeCipherSpec();
    @:keep
    public dynamic function _readRecord():go.Error return @:_0 __self__.value._readRecord();
    @:keep
    public dynamic function _newRecordHeaderError(_conn:go._internal.net.Net_conn.Conn, _msg:go.GoString):go._internal.crypto.tls.Tls_recordheadererror.RecordHeaderError return @:_0 __self__.value._newRecordHeaderError(_conn, _msg);
    @:keep
    public dynamic function netConn():go._internal.net.Net_conn.Conn return @:_0 __self__.value.netConn();
    @:keep
    public dynamic function setWriteDeadline(_t:go._internal.time.Time_time.Time):go.Error return @:_0 __self__.value.setWriteDeadline(_t);
    @:keep
    public dynamic function setReadDeadline(_t:go._internal.time.Time_time.Time):go.Error return @:_0 __self__.value.setReadDeadline(_t);
    @:keep
    public dynamic function setDeadline(_t:go._internal.time.Time_time.Time):go.Error return @:_0 __self__.value.setDeadline(_t);
    @:keep
    public dynamic function remoteAddr():go._internal.net.Net_addr.Addr return @:_0 __self__.value.remoteAddr();
    @:keep
    public dynamic function localAddr():go._internal.net.Net_addr.Addr return @:_0 __self__.value.localAddr();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.crypto.tls.Tls_connpointer.ConnPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
