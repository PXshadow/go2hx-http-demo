package go._internal.crypto.ecdsa;
@:structInit @:using(go._internal.crypto.ecdsa.Ecdsa_t_nistcurve_static_extension.T_nistCurve_static_extension) @:using(go._internal.crypto.ecdsa.Ecdsa_t_nistcurve_static_extension.T_nistCurve_static_extension) class T_nistCurve<Point> {
    public var n : go.Ref<go._internal.crypto.internal.bigmod.Bigmod_modulus.Modulus> = (null : go.Ref<go._internal.crypto.internal.bigmod.Bigmod_modulus.Modulus>);
    public function new(?n:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_modulus.Modulus>) {
        if (n != null) this.n = n;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "n", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotbigmoddotbigmod_modulusdotmodulus.__type__godot_internaldotcryptodotinternaldotbigmoddotBigmod_modulusdotModulus }) }, optional : false }])));
    public function __copy__() {
        return new T_nistCurve<Point>(n);
    }
}
