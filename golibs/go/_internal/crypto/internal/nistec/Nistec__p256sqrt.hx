package go._internal.crypto.internal.nistec;
import go._internal.errors.Errors;
import go._internal.crypto.subtle.Subtle;
function _p256Sqrt(_e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>, _x:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>):Bool {
        var _isSquare = false;
        var _candidate = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p256elementdotp256element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p256elementdotP256Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L448"
        go._internal.crypto.internal.nistec.Nistec__p256sqrtcandidate._p256SqrtCandidate(_candidate, _x);
        var _square = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p256elementdotp256element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p256elementdotP256Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>).square(_candidate);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L450"
        if (_square.equal(_x) != ((1 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L451"
            return _isSquare = false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L453"
        _e.set(_candidate);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L454"
        return _isSquare = true;
    }
