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
class TCPAddr_asInterface {
    @:keep
    public dynamic function _toLocal(_net:go.GoString):go._internal.net.Net_t_sockaddr.T_sockaddr return @:_0 __self__.value._toLocal(_net);
    @:keep
    public dynamic function _sockaddr(_family:go.GoInt):{ var _0 : go._internal.syscall.Syscall_sockaddr.Sockaddr; var _1 : go.Error; } return @:_0 __self__.value._sockaddr(_family);
    @:keep
    public dynamic function _family():go.GoInt return @:_0 __self__.value._family();
    @:keep
    public dynamic function _opAddr():go._internal.net.Net_addr.Addr return @:_0 __self__.value._opAddr();
    @:keep
    public dynamic function _isWildcard():Bool return @:_0 __self__.value._isWildcard();
    @:keep
    public dynamic function string():go.GoString return @:_0 __self__.value.string();
    @:keep
    public dynamic function network():go.GoString return @:_0 __self__.value.network();
    @:keep
    public dynamic function addrPort():go._internal.net.netip.Netip_addrport.AddrPort return @:_0 __self__.value.addrPort();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.net.Net_tcpaddrpointer.TCPAddrPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
