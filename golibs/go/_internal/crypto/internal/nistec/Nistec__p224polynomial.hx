package go._internal.crypto.internal.nistec;
import go._internal.errors.Errors;
import go._internal.crypto.subtle.Subtle;
function _p224Polynomial(_y2:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>, _x:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>):go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p224.go#L122"
        _y2.square(_x);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p224.go#L123"
        _y2.mul(_y2, _x);
        var _threeX = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p224elementdotp224element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p224elementdotP224Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p224element.P224Element>).add(_x, _x);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p224.go#L126"
        _threeX.add(_threeX, _x);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p224.go#L127"
        _y2.sub(_y2, _threeX);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p224.go#L129"
        return _y2.add(_y2, go._internal.crypto.internal.nistec.Nistec__p224b._p224B());
    }
