package go._internal.net.netip;
import go._internal.internal.bytealg.Bytealg;
import go._internal.errors.Errors;
import go._internal.strconv.Strconv;
import go._internal.internal.intern.Intern;
import go._internal.internal.itoa.Itoa;
import go._internal.math.bits.Bits;
@:structInit @:using(go._internal.net.netip.Netip_addr_static_extension.Addr_static_extension) @:using(go._internal.net.netip.Netip_addr_static_extension.Addr_static_extension) class Addr {
    public var _addr : go._internal.net.netip.Netip_t_uint128.T_uint128 = ({} : go._internal.net.netip.Netip_t_uint128.T_uint128);
    public var _z : go.Ref<go._internal.internal.intern.Intern_value.Value> = (null : go.Ref<go._internal.internal.intern.Intern_value.Value>);
    public function new(?_addr:go._internal.net.netip.Netip_t_uint128.T_uint128, ?_z:go.Ref<go._internal.internal.intern.Intern_value.Value>) {
        if (_addr != null) this._addr = _addr;
        if (_z != null) this._z = _z;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_addr", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnetipdotnetip_t_uint128dott_uint128.__type__godot_internaldotnetdotnetipdotNetip_t_uint128dotT_uint128 }, optional : false }, { name : "_z", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotinternaldotinterndotintern_valuedotvalue.__type__godot_internaldotinternaldotinterndotIntern_valuedotValue }) }, optional : false }])));
    public function __copy__() {
        return new Addr(_addr, _z);
    }
}
