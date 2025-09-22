package go._internal.crypto.internal.nistec;
import go._internal.errors.Errors;
import go._internal.crypto.subtle.Subtle;
function _p521Polynomial(_y2:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>, _x:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>):go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L122"
        _y2.square(_x);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L123"
        _y2.mul(_y2, _x);
        var _threeX = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p521elementdotp521element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p521elementdotP521Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>).add(_x, _x);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L126"
        _threeX.add(_threeX, _x);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L127"
        _y2.sub(_y2, _threeX);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L129"
        return _y2.add(_y2, go._internal.crypto.internal.nistec.Nistec__p521b._p521B());
    }
