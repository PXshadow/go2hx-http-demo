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
@:structInit @:using(go._internal.net.Net_t_addrportudpaddr_static_extension.T_addrPortUDPAddr_static_extension) @:using(go._internal.net.Net_t_addrportudpaddr_static_extension.T_addrPortUDPAddr_static_extension) class T_addrPortUDPAddr {
    @:embedded
    public var addrPort : go._internal.net.netip.Netip_addrport.AddrPort = ({} : go._internal.net.netip.Netip_addrport.AddrPort);
    public function new(?addrPort:go._internal.net.netip.Netip_addrport.AddrPort) {
        if (addrPort != null) this.addrPort = addrPort;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "addrPort", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnetipdotnetip_addrportdotaddrport.__type__godot_internaldotnetdotnetipdotNetip_addrportdotAddrPort }, optional : false }])));
    public var addr(get, never) : () -> go._internal.net.netip.Netip_addr.Addr;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_addr():() -> go._internal.net.netip.Netip_addr.Addr return @:check31 (this.addrPort ?? throw "null pointer dereference").addr;
    public var appendTo(get, never) : go.Slice<go.GoUInt8> -> go.Slice<go.GoUInt8>;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_appendTo():go.Slice<go.GoUInt8> -> go.Slice<go.GoUInt8> return @:check31 (this.addrPort ?? throw "null pointer dereference").appendTo;
    public var isValid(get, never) : () -> Bool;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_isValid():() -> Bool return @:check31 (this.addrPort ?? throw "null pointer dereference").isValid;
    public var marshalBinary(get, never) : () -> { var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_marshalBinary():() -> { var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:check31 (this.addrPort ?? throw "null pointer dereference").marshalBinary;
    public var marshalText(get, never) : () -> { var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_marshalText():() -> { var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:check31 (this.addrPort ?? throw "null pointer dereference").marshalText;
    public var port(get, never) : () -> go.GoUInt16;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_port():() -> go.GoUInt16 return @:check31 (this.addrPort ?? throw "null pointer dereference").port;
    public var string(get, never) : () -> go.GoString;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_string():() -> go.GoString return @:check31 (this.addrPort ?? throw "null pointer dereference").string;
    public var unmarshalBinary(get, never) : go.Slice<go.GoUInt8> -> go.Error;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_unmarshalBinary():go.Slice<go.GoUInt8> -> go.Error return @:check32 this.addrPort.unmarshalBinary;
    public var unmarshalText(get, never) : go.Slice<go.GoUInt8> -> go.Error;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_unmarshalText():go.Slice<go.GoUInt8> -> go.Error return @:check32 this.addrPort.unmarshalText;
    public function __copy__() {
        return new T_addrPortUDPAddr(addrPort);
    }
}
