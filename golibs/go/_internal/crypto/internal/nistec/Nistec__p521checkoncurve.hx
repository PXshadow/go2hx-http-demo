package go._internal.crypto.internal.nistec;
import go._internal.errors.Errors;
import go._internal.crypto.subtle.Subtle;
function _p521CheckOnCurve(_x:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>, _y:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>):go.Error {
        var _rhs = go._internal.crypto.internal.nistec.Nistec__p521polynomial._p521Polynomial((go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p521elementdotp521element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p521elementdotP521Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>), _x);
        var _lhs = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p521elementdotp521element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p521elementdotP521Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>).square(_y);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L136"
        if (_rhs.equal(_lhs) != ((1 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L137"
            return go._internal.errors.Errors_new_.new_(("P521 point not on curve" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L139"
        return (null : go.Error);
    }
