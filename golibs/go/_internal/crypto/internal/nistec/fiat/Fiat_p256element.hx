package go._internal.crypto.internal.nistec.fiat;
import go._internal.math.bits.Bits;
import go._internal.crypto.subtle.Subtle;
import go._internal.errors.Errors;
@:structInit @:using(go._internal.crypto.internal.nistec.fiat.Fiat_p256element_static_extension.P256Element_static_extension) @:using(go._internal.crypto.internal.nistec.fiat.Fiat_p256element_static_extension.P256Element_static_extension) class P256Element {
    public var _x : go._internal.crypto.internal.nistec.fiat.Fiat_t_p256montgomerydomainfieldelement.T_p256MontgomeryDomainFieldElement = new go._internal.crypto.internal.nistec.fiat.Fiat_t_p256montgomerydomainfieldelement.T_p256MontgomeryDomainFieldElement(4, 4, ...[for (i in 0 ... 4) (0 : go.GoUInt64)]);
    public function new(?_x:go._internal.crypto.internal.nistec.fiat.Fiat_t_p256montgomerydomainfieldelement.T_p256MontgomeryDomainFieldElement) {
        if (_x != null) this._x = _x;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_x", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p256montgomerydomainfieldelementdott_p256montgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p256montgomerydomainfieldelementdotT_p256MontgomeryDomainFieldElement }, optional : false }])));
    public function __copy__() {
        return new P256Element(_x);
    }
}
