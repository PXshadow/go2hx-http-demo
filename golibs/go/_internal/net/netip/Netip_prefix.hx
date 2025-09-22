package go._internal.net.netip;
import go._internal.internal.bytealg.Bytealg;
import go._internal.errors.Errors;
import go._internal.strconv.Strconv;
import go._internal.internal.intern.Intern;
import go._internal.internal.itoa.Itoa;
import go._internal.math.bits.Bits;
@:structInit @:using(go._internal.net.netip.Netip_prefix_static_extension.Prefix_static_extension) @:using(go._internal.net.netip.Netip_prefix_static_extension.Prefix_static_extension) class Prefix {
    public var _ip : go._internal.net.netip.Netip_addr.Addr = ({} : go._internal.net.netip.Netip_addr.Addr);
    public var _bitsPlusOne : go.GoUInt8 = 0;
    public function new(?_ip:go._internal.net.netip.Netip_addr.Addr, ?_bitsPlusOne:go.GoUInt8) {
        if (_ip != null) this._ip = _ip;
        if (_bitsPlusOne != null) this._bitsPlusOne = _bitsPlusOne;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_ip", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnetipdotnetip_addrdotaddr.__type__godot_internaldotnetdotnetipdotNetip_addrdotAddr }, optional : false }, { name : "_bitsPlusOne", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, optional : false }])));
    public function __copy__() {
        return new Prefix(_ip, _bitsPlusOne);
    }
}
