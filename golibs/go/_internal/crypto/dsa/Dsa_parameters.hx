package go._internal.crypto.dsa;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.math.big.Big;
import go._internal.crypto.internal.randutil.Randutil;
@:structInit @:using(go._internal.crypto.dsa.Dsa_parameters_static_extension.Parameters_static_extension) @:using(go._internal.crypto.dsa.Dsa_parameters_static_extension.Parameters_static_extension) class Parameters {
    public var p : go.Ref<go._internal.math.big.Big_int_.Int_> = (null : go.Ref<go._internal.math.big.Big_int_.Int_>);
    public var q : go.Ref<go._internal.math.big.Big_int_.Int_> = (null : go.Ref<go._internal.math.big.Big_int_.Int_>);
    public var g : go.Ref<go._internal.math.big.Big_int_.Int_> = (null : go.Ref<go._internal.math.big.Big_int_.Int_>);
    public function new(?p:go.Ref<go._internal.math.big.Big_int_.Int_>, ?q:go.Ref<go._internal.math.big.Big_int_.Int_>, ?g:go.Ref<go._internal.math.big.Big_int_.Int_>) {
        if (p != null) this.p = p;
        if (q != null) this.q = q;
        if (g != null) this.g = g;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "p", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ }) }, optional : false }, { name : "q", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ }) }, optional : false }, { name : "g", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ }) }, optional : false }])));
    public function __copy__() {
        return new Parameters(p, q, g);
    }
}
