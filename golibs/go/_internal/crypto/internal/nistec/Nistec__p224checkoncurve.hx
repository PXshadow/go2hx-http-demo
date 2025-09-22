package go._internal.crypto.internal.nistec;
import go._internal.errors.Errors;
import go._internal.crypto.subtle.Subtle;
function _p224CheckOnCurve(_x:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>, _y:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>):go.Error {
        var _rhs = go._internal.crypto.internal.nistec.Nistec__p224polynomial._p224Polynomial((go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p224elementdotp224element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p224elementdotP224Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>), _x);
        var _lhs = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p224elementdotp224element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p224elementdotP224Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>).square(_y);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p224.go#L136"
        if (_rhs.equal(_lhs) != ((1 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p224.go#L137"
            return go._internal.errors.Errors_new_.new_(("P224 point not on curve" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p224.go#L139"
        return (null : go.Error);
    }
