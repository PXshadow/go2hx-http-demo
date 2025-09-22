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
class IP_asInterface {
    @:keep
    public dynamic function _matchAddrFamily(_x:go._internal.net.Net_ip.IP):Bool return @:_0 __self__.value._matchAddrFamily(_x);
    @:keep
    public dynamic function equal(_x:go._internal.net.Net_ip.IP):Bool return @:_0 __self__.value.equal(_x);
    @:keep
    public dynamic function unmarshalText(_text:go.Slice<go.GoUInt8>):go.Error return @:_0 __self__.value.unmarshalText(_text);
    @:keep
    public dynamic function marshalText():{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:_0 __self__.value.marshalText();
    @:keep
    public dynamic function string():go.GoString return @:_0 __self__.value.string();
    @:keep
    public dynamic function mask(_mask:go._internal.net.Net_ipmask.IPMask):go._internal.net.Net_ip.IP return @:_0 __self__.value.mask(_mask);
    @:keep
    public dynamic function defaultMask():go._internal.net.Net_ipmask.IPMask return @:_0 __self__.value.defaultMask();
    @:keep
    public dynamic function to16():go._internal.net.Net_ip.IP return @:_0 __self__.value.to16();
    @:keep
    public dynamic function to4():go._internal.net.Net_ip.IP return @:_0 __self__.value.to4();
    @:keep
    public dynamic function isGlobalUnicast():Bool return @:_0 __self__.value.isGlobalUnicast();
    @:keep
    public dynamic function isLinkLocalUnicast():Bool return @:_0 __self__.value.isLinkLocalUnicast();
    @:keep
    public dynamic function isLinkLocalMulticast():Bool return @:_0 __self__.value.isLinkLocalMulticast();
    @:keep
    public dynamic function isInterfaceLocalMulticast():Bool return @:_0 __self__.value.isInterfaceLocalMulticast();
    @:keep
    public dynamic function isMulticast():Bool return @:_0 __self__.value.isMulticast();
    @:keep
    public dynamic function isPrivate():Bool return @:_0 __self__.value.isPrivate();
    @:keep
    public dynamic function isLoopback():Bool return @:_0 __self__.value.isLoopback();
    @:keep
    public dynamic function isUnspecified():Bool return @:_0 __self__.value.isUnspecified();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.net.Net_ippointer.IPPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
