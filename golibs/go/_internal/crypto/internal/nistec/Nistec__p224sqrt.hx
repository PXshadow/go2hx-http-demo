package go._internal.crypto.internal.nistec;
import go._internal.errors.Errors;
import go._internal.crypto.subtle.Subtle;
function _p224Sqrt(_e:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>, _x:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>):Bool {
        var _isSquare = false;
        var _candidate = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p224elementdotp224element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p224elementdotP224Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p224.go#L446"
        go._internal.crypto.internal.nistec.Nistec__p224sqrtcandidate._p224SqrtCandidate(_candidate, _x);
        var _square = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p224elementdotp224element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p224elementdotP224Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>).square(_candidate);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p224.go#L448"
        if (_square.equal(_x) != ((1 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p224.go#L449"
            return _isSquare = false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p224.go#L451"
        _e.set(_candidate);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p224.go#L452"
        return _isSquare = true;
    }
