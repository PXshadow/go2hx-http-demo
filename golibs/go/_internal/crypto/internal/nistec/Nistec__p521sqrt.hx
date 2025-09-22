package go._internal.crypto.internal.nistec;
import go._internal.errors.Errors;
import go._internal.crypto.subtle.Subtle;
function _p521Sqrt(_e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>, _x:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>):Bool {
        var _isSquare = false;
        var _candidate = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p521elementdotp521element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p521elementdotP521Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L446"
        go._internal.crypto.internal.nistec.Nistec__p521sqrtcandidate._p521SqrtCandidate(_candidate, _x);
        var _square = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p521elementdotp521element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p521elementdotP521Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>).square(_candidate);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L448"
        if (_square.equal(_x) != ((1 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L449"
            return _isSquare = false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L451"
        _e.set(_candidate);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L452"
        return _isSquare = true;
    }
