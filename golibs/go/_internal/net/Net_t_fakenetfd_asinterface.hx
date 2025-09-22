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
class T_fakeNetFD_asInterface {
    @:keep
    public dynamic function _dup():{ var _0 : go.Ref<go._internal.os.Os_file.File>; var _1 : go.Error; } return @:_0 __self__.value._dup();
    @:keep
    public dynamic function _writeMsg(_p:go.Slice<go.GoUInt8>, _oob:go.Slice<go.GoUInt8>, _sa:go._internal.syscall.Syscall_sockaddr.Sockaddr):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.Error; } return @:_0 __self__.value._writeMsg(_p, _oob, _sa);
    @:keep
    public dynamic function _writeToInet6(_p:go.Slice<go.GoUInt8>, _sa:go.Ref<go._internal.syscall.Syscall_sockaddrinet6.SockaddrInet6>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value._writeToInet6(_p, _sa);
    @:keep
    public dynamic function _writeToInet4(_p:go.Slice<go.GoUInt8>, _sa:go.Ref<go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value._writeToInet4(_p, _sa);
    @:keep
    public dynamic function _writeTo(_p:go.Slice<go.GoUInt8>, _sa:go._internal.syscall.Syscall_sockaddr.Sockaddr):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value._writeTo(_p, _sa);
    @:keep
    public dynamic function _writeMsgInet6(_p:go.Slice<go.GoUInt8>, _oob:go.Slice<go.GoUInt8>, _sa:go.Ref<go._internal.syscall.Syscall_sockaddrinet6.SockaddrInet6>):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.Error; } return @:_0 __self__.value._writeMsgInet6(_p, _oob, _sa);
    @:keep
    public dynamic function _writeMsgInet4(_p:go.Slice<go.GoUInt8>, _oob:go.Slice<go.GoUInt8>, _sa:go.Ref<go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4>):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.Error; } return @:_0 __self__.value._writeMsgInet4(_p, _oob, _sa);
    @:keep
    public dynamic function _readMsgInet6(_p:go.Slice<go.GoUInt8>, _oob:go.Slice<go.GoUInt8>, _flags:go.GoInt, _sa:go.Ref<go._internal.syscall.Syscall_sockaddrinet6.SockaddrInet6>):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.GoInt; var _3 : go.Error; } return @:_0 __self__.value._readMsgInet6(_p, _oob, _flags, _sa);
    @:keep
    public dynamic function _readMsgInet4(_p:go.Slice<go.GoUInt8>, _oob:go.Slice<go.GoUInt8>, _flags:go.GoInt, _sa:go.Ref<go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4>):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.GoInt; var _3 : go.Error; } return @:_0 __self__.value._readMsgInet4(_p, _oob, _flags, _sa);
    @:keep
    public dynamic function _readMsg(_p:go.Slice<go.GoUInt8>, _oob:go.Slice<go.GoUInt8>, _flags:go.GoInt):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.GoInt; var _3 : go._internal.syscall.Syscall_sockaddr.Sockaddr; var _4 : go.Error; } return @:_0 __self__.value._readMsg(_p, _oob, _flags);
    @:keep
    public dynamic function _readFromInet6(_p:go.Slice<go.GoUInt8>, _sa:go.Ref<go._internal.syscall.Syscall_sockaddrinet6.SockaddrInet6>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value._readFromInet6(_p, _sa);
    @:keep
    public dynamic function _readFromInet4(_p:go.Slice<go.GoUInt8>, _sa:go.Ref<go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value._readFromInet4(_p, _sa);
    @:keep
    public dynamic function _readFrom(_p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go._internal.syscall.Syscall_sockaddr.Sockaddr; var _2 : go.Error; } return @:_0 __self__.value._readFrom(_p);
    @:keep
    public dynamic function _connect(_ctx:go._internal.context.Context_context.Context, _la:go._internal.syscall.Syscall_sockaddr.Sockaddr, _ra:go._internal.syscall.Syscall_sockaddr.Sockaddr):{ var _0 : go._internal.syscall.Syscall_sockaddr.Sockaddr; var _1 : go.Error; } return @:_0 __self__.value._connect(_ctx, _la, _ra);
    @:keep
    public dynamic function setWriteDeadline(_t:go._internal.time.Time_time.Time):go.Error return @:_0 __self__.value.setWriteDeadline(_t);
    @:keep
    public dynamic function setReadDeadline(_t:go._internal.time.Time_time.Time):go.Error return @:_0 __self__.value.setReadDeadline(_t);
    @:keep
    public dynamic function setDeadline(_t:go._internal.time.Time_time.Time):go.Error return @:_0 __self__.value.setDeadline(_t);
    @:keep
    public dynamic function _accept():{ var _0 : go.Ref<go._internal.net.Net_t_netfd.T_netFD>; var _1 : go.Error; } return @:_0 __self__.value._accept();
    @:keep
    public dynamic function _closeWrite():go.Error return @:_0 __self__.value._closeWrite();
    @:keep
    public dynamic function _closeRead():go.Error return @:_0 __self__.value._closeRead();
    @:keep
    public dynamic function close():go.Error return @:_0 __self__.value.close();
    @:keep
    public dynamic function write(_p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.write(_p);
    @:keep
    public dynamic function read(_p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.read(_p);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.net.Net_t_fakenetfdpointer.T_fakeNetFDPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
