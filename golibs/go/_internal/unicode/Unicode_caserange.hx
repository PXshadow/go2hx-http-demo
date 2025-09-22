package go._internal.unicode;
@:structInit @:using(go._internal.unicode.Unicode_caserange_static_extension.CaseRange_static_extension) @:using(go._internal.unicode.Unicode_caserange_static_extension.CaseRange_static_extension) class CaseRange {
    public var lo : go.GoUInt32 = 0;
    public var hi : go.GoUInt32 = 0;
    public var delta : go._internal.unicode.Unicode_t_d.T_d = new go._internal.unicode.Unicode_t_d.T_d(3, 3, ...[for (i in 0 ... 3) (0 : go.GoInt32)]);
    public function new(?lo:go.GoUInt32, ?hi:go.GoUInt32, ?delta:go._internal.unicode.Unicode_t_d.T_d) {
        if (lo != null) this.lo = lo;
        if (hi != null) this.hi = hi;
        if (delta != null) this.delta = delta;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "lo", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false }, { name : "hi", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false }, { name : "delta", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotunicodedotunicode_t_ddott_d.__type__godot_internaldotunicodedotUnicode_t_ddotT_d }, optional : false }])));
    public function __copy__() {
        return new CaseRange(lo, hi, delta);
    }
}
