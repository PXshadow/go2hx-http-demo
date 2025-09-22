package go._internal.crypto.elliptic;
@:structInit @:using(go._internal.crypto.elliptic.Elliptic_curveparams_static_extension.CurveParams_static_extension) @:using(go._internal.crypto.elliptic.Elliptic_curveparams_static_extension.CurveParams_static_extension) class CurveParams {
    public var p : go.Ref<go._internal.math.big.Big_int_.Int_> = (null : go.Ref<go._internal.math.big.Big_int_.Int_>);
    public var n : go.Ref<go._internal.math.big.Big_int_.Int_> = (null : go.Ref<go._internal.math.big.Big_int_.Int_>);
    public var b : go.Ref<go._internal.math.big.Big_int_.Int_> = (null : go.Ref<go._internal.math.big.Big_int_.Int_>);
    public var gx : go.Ref<go._internal.math.big.Big_int_.Int_> = (null : go.Ref<go._internal.math.big.Big_int_.Int_>);
    public var gy : go.Ref<go._internal.math.big.Big_int_.Int_> = (null : go.Ref<go._internal.math.big.Big_int_.Int_>);
    public var bitSize : go.GoInt = 0;
    public var name : go.GoString = "";
    public function new(?p:go.Ref<go._internal.math.big.Big_int_.Int_>, ?n:go.Ref<go._internal.math.big.Big_int_.Int_>, ?b:go.Ref<go._internal.math.big.Big_int_.Int_>, ?gx:go.Ref<go._internal.math.big.Big_int_.Int_>, ?gy:go.Ref<go._internal.math.big.Big_int_.Int_>, ?bitSize:go.GoInt, ?name:go.GoString) {
        if (p != null) this.p = p;
        if (n != null) this.n = n;
        if (b != null) this.b = b;
        if (gx != null) this.gx = gx;
        if (gy != null) this.gy = gy;
        if (bitSize != null) this.bitSize = bitSize;
        if (name != null) this.name = name;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "p", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ }) }, optional : false }, { name : "n", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ }) }, optional : false }, { name : "b", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ }) }, optional : false }, { name : "gx", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ }) }, optional : false }, { name : "gy", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ }) }, optional : false }, { name : "bitSize", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "name", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }])));
    public function __copy__() {
        return new CurveParams(p, n, b, gx, gy, bitSize, name);
    }
}
