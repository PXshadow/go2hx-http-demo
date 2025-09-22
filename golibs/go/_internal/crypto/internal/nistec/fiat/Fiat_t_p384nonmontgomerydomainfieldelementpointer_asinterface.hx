package go._internal.crypto.internal.nistec.fiat;
import go._internal.math.bits.Bits;
import go._internal.crypto.subtle.Subtle;
import go._internal.errors.Errors;
class T_p384NonMontgomeryDomainFieldElementPointer_asInterface {
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.crypto.internal.nistec.fiat.Fiat_t_p384nonmontgomerydomainfieldelementpointerpointer.T_p384NonMontgomeryDomainFieldElementPointerPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
