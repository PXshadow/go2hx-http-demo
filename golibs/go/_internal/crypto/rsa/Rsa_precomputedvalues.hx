package go._internal.crypto.rsa;
import go._internal.errors.Errors;
import go._internal.math.big.Big;
import go._internal.crypto.internal.randutil.Randutil;
import go._internal.crypto.internal.boring.Boring;
import go._internal.crypto.subtle.Subtle;
import go._internal.io.Io;
import go._internal.bytes.Bytes;
import go._internal.crypto.internal.boring.bbig.Bbig;
import go._internal.crypto.internal.bigmod.Bigmod;
import go._internal.math.Math;
import go._internal.crypto.rand.Rand;
@:structInit @:using(go._internal.crypto.rsa.Rsa_precomputedvalues_static_extension.PrecomputedValues_static_extension) @:using(go._internal.crypto.rsa.Rsa_precomputedvalues_static_extension.PrecomputedValues_static_extension) class PrecomputedValues {
    public var dp : go.Ref<go._internal.math.big.Big_int_.Int_> = (null : go.Ref<go._internal.math.big.Big_int_.Int_>);
    public var dq : go.Ref<go._internal.math.big.Big_int_.Int_> = (null : go.Ref<go._internal.math.big.Big_int_.Int_>);
    public var qinv : go.Ref<go._internal.math.big.Big_int_.Int_> = (null : go.Ref<go._internal.math.big.Big_int_.Int_>);
    public var cRTValues : go.Slice<go._internal.crypto.rsa.Rsa_crtvalue.CRTValue> = (null : go.Slice<go._internal.crypto.rsa.Rsa_crtvalue.CRTValue>);
    public var _n : go.Ref<go._internal.crypto.internal.bigmod.Bigmod_modulus.Modulus> = (null : go.Ref<go._internal.crypto.internal.bigmod.Bigmod_modulus.Modulus>);
    public var _p : go.Ref<go._internal.crypto.internal.bigmod.Bigmod_modulus.Modulus> = (null : go.Ref<go._internal.crypto.internal.bigmod.Bigmod_modulus.Modulus>);
    public var _q : go.Ref<go._internal.crypto.internal.bigmod.Bigmod_modulus.Modulus> = (null : go.Ref<go._internal.crypto.internal.bigmod.Bigmod_modulus.Modulus>);
    public function new(?dp:go.Ref<go._internal.math.big.Big_int_.Int_>, ?dq:go.Ref<go._internal.math.big.Big_int_.Int_>, ?qinv:go.Ref<go._internal.math.big.Big_int_.Int_>, ?cRTValues:go.Slice<go._internal.crypto.rsa.Rsa_crtvalue.CRTValue>, ?_n:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_modulus.Modulus>, ?_p:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_modulus.Modulus>, ?_q:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_modulus.Modulus>) {
        if (dp != null) this.dp = dp;
        if (dq != null) this.dq = dq;
        if (qinv != null) this.qinv = qinv;
        if (cRTValues != null) this.cRTValues = cRTValues;
        if (_n != null) this._n = _n;
        if (_p != null) this._p = _p;
        if (_q != null) this._q = _q;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "dp", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ }) }, optional : false }, { name : "dq", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ }) }, optional : false }, { name : "qinv", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ }) }, optional : false }, { name : "cRTValues", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_crtvaluedotcrtvalue.__type__godot_internaldotcryptodotrsadotRsa_crtvaluedotCRTValue }) }, optional : false }, { name : "_n", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotbigmoddotbigmod_modulusdotmodulus.__type__godot_internaldotcryptodotinternaldotbigmoddotBigmod_modulusdotModulus }) }, optional : false }, { name : "_p", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotbigmoddotbigmod_modulusdotmodulus.__type__godot_internaldotcryptodotinternaldotbigmoddotBigmod_modulusdotModulus }) }, optional : false }, { name : "_q", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotbigmoddotbigmod_modulusdotmodulus.__type__godot_internaldotcryptodotinternaldotbigmoddotBigmod_modulusdotModulus }) }, optional : false }])));
    public function __copy__() {
        return new PrecomputedValues(dp, dq, qinv, cRTValues, _n, _p, _q);
    }
}
