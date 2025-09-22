package go._internal.crypto.internal.edwards25519;
import go._internal.math.bits.Bits;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.subtle.Subtle;
@:structInit @:using(go._internal.crypto.internal.edwards25519.Edwards25519_scalar_static_extension.Scalar_static_extension) @:using(go._internal.crypto.internal.edwards25519.Edwards25519_scalar_static_extension.Scalar_static_extension) class Scalar {
    public var _s : go._internal.crypto.internal.edwards25519.Edwards25519_t_fiatscalarmontgomerydomainfieldelement.T_fiatScalarMontgomeryDomainFieldElement = new go._internal.crypto.internal.edwards25519.Edwards25519_t_fiatscalarmontgomerydomainfieldelement.T_fiatScalarMontgomeryDomainFieldElement(4, 4, ...[for (i in 0 ... 4) (0 : go.GoUInt64)]);
    public function new(?_s:go._internal.crypto.internal.edwards25519.Edwards25519_t_fiatscalarmontgomerydomainfieldelement.T_fiatScalarMontgomeryDomainFieldElement) {
        if (_s != null) this._s = _s;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_s", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotedwards25519dotedwards25519_t_fiatscalarmontgomerydomainfieldelementdott_fiatscalarmontgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotedwards25519dotEdwards25519_t_fiatscalarmontgomerydomainfieldelementdotT_fiatScalarMontgomeryDomainFieldElement }, optional : false }])));
    public function __copy__() {
        return new Scalar(_s);
    }
}
