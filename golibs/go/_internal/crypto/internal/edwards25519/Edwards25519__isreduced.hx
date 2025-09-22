package go._internal.crypto.internal.edwards25519;
import go._internal.math.bits.Bits;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.subtle.Subtle;
function _isReduced(_s:go.Slice<go.GoUInt8>):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalar.go#L178"
        if ((_s.length) != ((32 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalar.go#L179"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalar.go#L182"
        {
            var _i = ((_s.length) - (1 : go.GoInt) : go.GoInt);
            while ((_i >= (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalar.go#L183"
                if ((_s[(_i : go.GoInt)] > go._internal.crypto.internal.edwards25519.Edwards25519__scalarminusonebytes._scalarMinusOneBytes[(_i : go.GoInt)] : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalar.go#L185"
                    return false;
                } else if ((_s[(_i : go.GoInt)] < go._internal.crypto.internal.edwards25519.Edwards25519__scalarminusonebytes._scalarMinusOneBytes[(_i : go.GoInt)] : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalar.go#L187"
                    return true;
                };
                _i--;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/edwards25519/scalar.go#L190"
        return true;
    }
