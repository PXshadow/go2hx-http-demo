package go._internal.net;
import go._internal.net.netip.Netip;
import go._internal.internal.godebug.Godebug;
import go._internal.os.Os;
import go._internal.syscall.Syscall;
import go._internal.errors.Errors;
import go._internal.time.Time;
import go._internal.internal.poll.Poll;
import go._internal.sort.Sort;
import go._internal.context.Context;
import go._internal.internal.itoa.Itoa;
import go._internal.internal.bytealg.Bytealg;
import go._internal.io.fs.Fs;
import go._internal.io.Io;
import go._internal.sync.atomic_.Atomic_;
import _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage;
import go._internal.runtime.Runtime;
@:keep @:allow(go._internal.net.Net.T_netFD_asInterface) class T_netFD_static_extension {
    @:embedded
    @:embeddededffieldsffun
    public static function _writeToInet6( __self__:go._internal.net.Net_t_netfd.T_netFD, _0:go.Slice<go.GoUInt8>, _1:go.Ref<go._internal.syscall.Syscall_sockaddrinet6.SockaddrInet6>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_5 __self__._writeToInet6(_0, _1);
    @:embedded
    @:embeddededffieldsffun
    public static function _writeToInet4( __self__:go._internal.net.Net_t_netfd.T_netFD, _0:go.Slice<go.GoUInt8>, _1:go.Ref<go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_5 __self__._writeToInet4(_0, _1);
    @:embedded
    @:embeddededffieldsffun
    public static function _writeTo( __self__:go._internal.net.Net_t_netfd.T_netFD, _0:go.Slice<go.GoUInt8>, _1:go._internal.syscall.Syscall_sockaddr.Sockaddr):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_5 __self__._writeTo(_0, _1);
    @:embedded
    @:embeddededffieldsffun
    public static function _writeMsgInet6( __self__:go._internal.net.Net_t_netfd.T_netFD, _0:go.Slice<go.GoUInt8>, _1:go.Slice<go.GoUInt8>, _2:go.Ref<go._internal.syscall.Syscall_sockaddrinet6.SockaddrInet6>):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.Error; } return @:_5 __self__._writeMsgInet6(_0, _1, _2);
    @:embedded
    @:embeddededffieldsffun
    public static function _writeMsgInet4( __self__:go._internal.net.Net_t_netfd.T_netFD, _0:go.Slice<go.GoUInt8>, _1:go.Slice<go.GoUInt8>, _2:go.Ref<go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4>):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.Error; } return @:_5 __self__._writeMsgInet4(_0, _1, _2);
    @:embedded
    @:embeddededffieldsffun
    public static function _writeMsg( __self__:go._internal.net.Net_t_netfd.T_netFD, _0:go.Slice<go.GoUInt8>, _1:go.Slice<go.GoUInt8>, _2:go._internal.syscall.Syscall_sockaddr.Sockaddr):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.Error; } return @:_5 __self__._writeMsg(_0, _1, _2);
    @:embedded
    @:embeddededffieldsffun
    public static function _readMsgInet6( __self__:go._internal.net.Net_t_netfd.T_netFD, _0:go.Slice<go.GoUInt8>, _1:go.Slice<go.GoUInt8>, _2:go.GoInt, _3:go.Ref<go._internal.syscall.Syscall_sockaddrinet6.SockaddrInet6>):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.GoInt; var _3 : go.Error; } return @:_5 __self__._readMsgInet6(_0, _1, _2, _3);
    @:embedded
    @:embeddededffieldsffun
    public static function _readMsgInet4( __self__:go._internal.net.Net_t_netfd.T_netFD, _0:go.Slice<go.GoUInt8>, _1:go.Slice<go.GoUInt8>, _2:go.GoInt, _3:go.Ref<go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4>):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.GoInt; var _3 : go.Error; } return @:_5 __self__._readMsgInet4(_0, _1, _2, _3);
    @:embedded
    @:embeddededffieldsffun
    public static function _readMsg( __self__:go._internal.net.Net_t_netfd.T_netFD, _0:go.Slice<go.GoUInt8>, _1:go.Slice<go.GoUInt8>, _2:go.GoInt):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.GoInt; var _3 : go._internal.syscall.Syscall_sockaddr.Sockaddr; var _4 : go.Error; } return @:_5 __self__._readMsg(_0, _1, _2);
    @:embedded
    @:embeddededffieldsffun
    public static function _readFromInet6( __self__:go._internal.net.Net_t_netfd.T_netFD, _0:go.Slice<go.GoUInt8>, _1:go.Ref<go._internal.syscall.Syscall_sockaddrinet6.SockaddrInet6>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_5 __self__._readFromInet6(_0, _1);
    @:embedded
    @:embeddededffieldsffun
    public static function _readFromInet4( __self__:go._internal.net.Net_t_netfd.T_netFD, _0:go.Slice<go.GoUInt8>, _1:go.Ref<go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_5 __self__._readFromInet4(_0, _1);
    @:embedded
    @:embeddededffieldsffun
    public static function _readFrom( __self__:go._internal.net.Net_t_netfd.T_netFD, _0:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go._internal.syscall.Syscall_sockaddr.Sockaddr; var _2 : go.Error; } return @:_5 __self__._readFrom(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function _dup( __self__:go._internal.net.Net_t_netfd.T_netFD):{ var _0 : go.Ref<go._internal.os.Os_file.File>; var _1 : go.Error; } return @:_5 __self__._dup();
    @:embedded
    @:embeddededffieldsffun
    public static function _connect( __self__:go._internal.net.Net_t_netfd.T_netFD, _0:go._internal.context.Context_context.Context, _1:go._internal.syscall.Syscall_sockaddr.Sockaddr, _2:go._internal.syscall.Syscall_sockaddr.Sockaddr):{ var _0 : go._internal.syscall.Syscall_sockaddr.Sockaddr; var _1 : go.Error; } return @:_5 __self__._connect(_0, _1, _2);
    @:embedded
    @:embeddededffieldsffun
    public static function _closeWrite( __self__:go._internal.net.Net_t_netfd.T_netFD):go.Error return @:_5 __self__._closeWrite();
    @:embedded
    @:embeddededffieldsffun
    public static function _closeRead( __self__:go._internal.net.Net_t_netfd.T_netFD):go.Error return @:_5 __self__._closeRead();
    @:embedded
    @:embeddededffieldsffun
    public static function _accept( __self__:go._internal.net.Net_t_netfd.T_netFD):{ var _0 : go.Ref<go._internal.net.Net_t_netfd.T_netFD>; var _1 : go.Error; } return @:_5 __self__._accept();
    @:embedded
    @:embeddededffieldsffun
    public static function write( __self__:go._internal.net.Net_t_netfd.T_netFD, _0:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_5 __self__.write(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function setWriteDeadline( __self__:go._internal.net.Net_t_netfd.T_netFD, _0:go._internal.time.Time_time.Time):go.Error return @:_5 __self__.setWriteDeadline(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function setReadDeadline( __self__:go._internal.net.Net_t_netfd.T_netFD, _0:go._internal.time.Time_time.Time):go.Error return @:_5 __self__.setReadDeadline(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function setDeadline( __self__:go._internal.net.Net_t_netfd.T_netFD, _0:go._internal.time.Time_time.Time):go.Error return @:_5 __self__.setDeadline(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function read( __self__:go._internal.net.Net_t_netfd.T_netFD, _0:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_5 __self__.read(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function close( __self__:go._internal.net.Net_t_netfd.T_netFD):go.Error return @:_5 __self__.close();
}
