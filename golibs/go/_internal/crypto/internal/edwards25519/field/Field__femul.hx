package go._internal.crypto.internal.edwards25519.field;
import go._internal.math.bits.Bits;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.subtle.Subtle;
function _feMul(_v:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>, _x:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>, _y:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>):Void {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/field/fe_amd64_noasm.go#L9"
        go._internal.crypto.internal.edwards25519.field.Field__femulgeneric._feMulGeneric(_v, _x, _y);
    }
