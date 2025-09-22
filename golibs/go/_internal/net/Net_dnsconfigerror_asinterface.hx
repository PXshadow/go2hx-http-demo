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
class DNSConfigError_asInterface {
    @:keep
    public dynamic function temporary():Bool return @:_0 __self__.value.temporary();
    @:keep
    public dynamic function timeout():Bool return @:_0 __self__.value.timeout();
    @:keep
    public dynamic function error():go.GoString return @:_0 __self__.value.error();
    @:keep
    public dynamic function unwrap():go.Error return @:_0 __self__.value.unwrap();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.net.Net_dnsconfigerrorpointer.DNSConfigErrorPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
