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
class T_addrPortUDPAddr_asInterface {
    @:keep
    public dynamic function network():go.GoString return @:_0 __self__.value.network();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function unmarshalText(_0:go.Slice<go.GoUInt8>):go.Error return @:_0 __self__.value.unmarshalText(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function unmarshalBinary(_0:go.Slice<go.GoUInt8>):go.Error return @:_0 __self__.value.unmarshalBinary(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function string():go.GoString return @:_0 __self__.value.string();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function port():go.GoUInt16 return @:_0 __self__.value.port();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function marshalText():{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:_0 __self__.value.marshalText();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function marshalBinary():{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:_0 __self__.value.marshalBinary();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function isValid():Bool return @:_0 __self__.value.isValid();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function appendTo(_0:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> return @:_0 __self__.value.appendTo(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function addr():go._internal.net.netip.Netip_addr.Addr return @:_0 __self__.value.addr();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.net.Net_t_addrportudpaddrpointer.T_addrPortUDPAddrPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
