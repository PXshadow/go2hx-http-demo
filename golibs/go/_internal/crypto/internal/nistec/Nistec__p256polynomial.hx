package go._internal.crypto.internal.nistec;
import go._internal.errors.Errors;
import go._internal.crypto.subtle.Subtle;
function _p256Polynomial(_y2:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>, _x:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>):go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L124"
        _y2.square(_x);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L125"
        _y2.mul(_y2, _x);
        var _threeX = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p256elementdotp256element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p256elementdotP256Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>).add(_x, _x);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L128"
        _threeX.add(_threeX, _x);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L129"
        _y2.sub(_y2, _threeX);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L131"
        return _y2.add(_y2, go._internal.crypto.internal.nistec.Nistec__p256b._p256B());
    }
