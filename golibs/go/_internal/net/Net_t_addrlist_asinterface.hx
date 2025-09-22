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
class T_addrList_asInterface {
    @:keep
    public dynamic function _partition(_strategy:go._internal.net.Net_addr.Addr -> Bool):{ var _0 : go._internal.net.Net_t_addrlist.T_addrList; var _1 : go._internal.net.Net_t_addrlist.T_addrList; } return @:_0 __self__.value._partition(_strategy);
    @:keep
    public dynamic function _first(_strategy:go._internal.net.Net_addr.Addr -> Bool):go._internal.net.Net_addr.Addr return @:_0 __self__.value._first(_strategy);
    @:keep
    public dynamic function _forResolve(_network:go.GoString, _addr:go.GoString):go._internal.net.Net_addr.Addr return @:_0 __self__.value._forResolve(_network, _addr);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.net.Net_t_addrlistpointer.T_addrListPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
