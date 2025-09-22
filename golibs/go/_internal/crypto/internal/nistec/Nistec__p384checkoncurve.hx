package go._internal.crypto.internal.nistec;
import go._internal.errors.Errors;
import go._internal.crypto.subtle.Subtle;
function _p384CheckOnCurve(_x:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element>, _y:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element>):go.Error {
        var _rhs = go._internal.crypto.internal.nistec.Nistec__p384polynomial._p384Polynomial((go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p384elementdotp384element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p384elementdotP384Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element>), _x);
        var _lhs = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p384elementdotp384element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p384elementdotP384Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p384element.P384Element>).square(_y);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L136"
        if (_rhs.equal(_lhs) != ((1 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L137"
            return go._internal.errors.Errors_new_.new_(("P384 point not on curve" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p384.go#L139"
        return (null : go.Error);
    }
