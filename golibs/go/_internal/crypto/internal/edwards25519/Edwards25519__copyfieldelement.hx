package go._internal.crypto.internal.edwards25519;
import go._internal.math.bits.Bits;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.subtle.Subtle;
function _copyFieldElement(_buf:go.Ref<go.GoArray<go.GoUInt8>>, _v:go.Ref<go._internal.crypto.internal.edwards25519.field.Field_element.Element>):go.Slice<go.GoUInt8> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/edwards25519.go#L189"
        (_buf.__slice__(0) : go.Slice<go.GoUInt8>).__copyTo__(_v.bytes());
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/edwards25519.go#L190"
        return (_buf.__slice__(0) : go.Slice<go.GoUInt8>);
    }
