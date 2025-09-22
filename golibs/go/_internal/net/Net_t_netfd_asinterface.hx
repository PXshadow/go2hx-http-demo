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
class T_netFD_asInterface {
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _writeToInet6(_0:go.Slice<go.GoUInt8>, _1:go.Ref<go._internal.syscall.Syscall_sockaddrinet6.SockaddrInet6>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value._writeToInet6(_0, _1);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _writeToInet4(_0:go.Slice<go.GoUInt8>, _1:go.Ref<go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value._writeToInet4(_0, _1);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _writeTo(_0:go.Slice<go.GoUInt8>, _1:go._internal.syscall.Syscall_sockaddr.Sockaddr):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value._writeTo(_0, _1);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _writeMsgInet6(_0:go.Slice<go.GoUInt8>, _1:go.Slice<go.GoUInt8>, _2:go.Ref<go._internal.syscall.Syscall_sockaddrinet6.SockaddrInet6>):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.Error; } return @:_0 __self__.value._writeMsgInet6(_0, _1, _2);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _writeMsgInet4(_0:go.Slice<go.GoUInt8>, _1:go.Slice<go.GoUInt8>, _2:go.Ref<go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4>):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.Error; } return @:_0 __self__.value._writeMsgInet4(_0, _1, _2);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _writeMsg(_0:go.Slice<go.GoUInt8>, _1:go.Slice<go.GoUInt8>, _2:go._internal.syscall.Syscall_sockaddr.Sockaddr):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.Error; } return @:_0 __self__.value._writeMsg(_0, _1, _2);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _readMsgInet6(_0:go.Slice<go.GoUInt8>, _1:go.Slice<go.GoUInt8>, _2:go.GoInt, _3:go.Ref<go._internal.syscall.Syscall_sockaddrinet6.SockaddrInet6>):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.GoInt; var _3 : go.Error; } return @:_0 __self__.value._readMsgInet6(_0, _1, _2, _3);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _readMsgInet4(_0:go.Slice<go.GoUInt8>, _1:go.Slice<go.GoUInt8>, _2:go.GoInt, _3:go.Ref<go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4>):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.GoInt; var _3 : go.Error; } return @:_0 __self__.value._readMsgInet4(_0, _1, _2, _3);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _readMsg(_0:go.Slice<go.GoUInt8>, _1:go.Slice<go.GoUInt8>, _2:go.GoInt):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.GoInt; var _3 : go._internal.syscall.Syscall_sockaddr.Sockaddr; var _4 : go.Error; } return @:_0 __self__.value._readMsg(_0, _1, _2);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _readFromInet6(_0:go.Slice<go.GoUInt8>, _1:go.Ref<go._internal.syscall.Syscall_sockaddrinet6.SockaddrInet6>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value._readFromInet6(_0, _1);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _readFromInet4(_0:go.Slice<go.GoUInt8>, _1:go.Ref<go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value._readFromInet4(_0, _1);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _readFrom(_0:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go._internal.syscall.Syscall_sockaddr.Sockaddr; var _2 : go.Error; } return @:_0 __self__.value._readFrom(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _dup():{ var _0 : go.Ref<go._internal.os.Os_file.File>; var _1 : go.Error; } return @:_0 __self__.value._dup();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _connect(_0:go._internal.context.Context_context.Context, _1:go._internal.syscall.Syscall_sockaddr.Sockaddr, _2:go._internal.syscall.Syscall_sockaddr.Sockaddr):{ var _0 : go._internal.syscall.Syscall_sockaddr.Sockaddr; var _1 : go.Error; } return @:_0 __self__.value._connect(_0, _1, _2);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _closeWrite():go.Error return @:_0 __self__.value._closeWrite();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _closeRead():go.Error return @:_0 __self__.value._closeRead();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _accept():{ var _0 : go.Ref<go._internal.net.Net_t_netfd.T_netFD>; var _1 : go.Error; } return @:_0 __self__.value._accept();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function write(_0:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.write(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function setWriteDeadline(_0:go._internal.time.Time_time.Time):go.Error return @:_0 __self__.value.setWriteDeadline(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function setReadDeadline(_0:go._internal.time.Time_time.Time):go.Error return @:_0 __self__.value.setReadDeadline(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function setDeadline(_0:go._internal.time.Time_time.Time):go.Error return @:_0 __self__.value.setDeadline(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function read(_0:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.read(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function close():go.Error return @:_0 __self__.value.close();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.net.Net_t_netfdpointer.T_netFDPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
