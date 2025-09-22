package go._internal.crypto.internal.nistec.fiat;
import go._internal.math.bits.Bits;
import go._internal.crypto.subtle.Subtle;
import go._internal.errors.Errors;
@:structInit @:using(go._internal.crypto.internal.nistec.fiat.Fiat_p224element_static_extension.P224Element_static_extension) @:using(go._internal.crypto.internal.nistec.fiat.Fiat_p224element_static_extension.P224Element_static_extension) class P224Element {
    public var _x : go._internal.crypto.internal.nistec.fiat.Fiat_t_p224montgomerydomainfieldelement.T_p224MontgomeryDomainFieldElement = new go._internal.crypto.internal.nistec.fiat.Fiat_t_p224montgomerydomainfieldelement.T_p224MontgomeryDomainFieldElement(4, 4, ...[for (i in 0 ... 4) (0 : go.GoUInt64)]);
    public function new(?_x:go._internal.crypto.internal.nistec.fiat.Fiat_t_p224montgomerydomainfieldelement.T_p224MontgomeryDomainFieldElement) {
        if (_x != null) this._x = _x;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_x", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_t_p224montgomerydomainfieldelementdott_p224montgomerydomainfieldelement.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_t_p224montgomerydomainfieldelementdotT_p224MontgomeryDomainFieldElement }, optional : false }])));
    public function __copy__() {
        return new P224Element(_x);
    }
}
