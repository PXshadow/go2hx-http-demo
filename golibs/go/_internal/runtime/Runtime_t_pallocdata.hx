package go._internal.runtime;
@:structInit @:using(go._internal.runtime.Runtime_t_pallocdata_static_extension.T_pallocData_static_extension) @:using(go._internal.runtime.Runtime_t_pallocdata_static_extension.T_pallocData_static_extension) class T_pallocData {
    @:embedded
    public var _pallocBits : go._internal.runtime.Runtime_t_pallocbits.T_pallocBits = new go._internal.runtime.Runtime_t_pallocbits.T_pallocBits(8, 8, ...[for (i in 0 ... 8) (0 : go.GoUInt64)]);
    public function new(?_pallocBits:go._internal.runtime.Runtime_t_pallocbits.T_pallocBits) {
        if (_pallocBits != null) this._pallocBits = _pallocBits;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_pallocBits", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotruntimedotruntime_t_pallocbitsdott_pallocbits.__type__godot_internaldotruntimedotRuntime_t_pallocbitsdotT_pallocBits }, optional : false }])));
    public function __copy__() {
        return new T_pallocData(_pallocBits);
    }
}
