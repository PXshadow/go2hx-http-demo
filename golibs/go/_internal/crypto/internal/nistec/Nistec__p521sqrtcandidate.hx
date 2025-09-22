package go._internal.crypto.internal.nistec;
import go._internal.errors.Errors;
import go._internal.crypto.subtle.Subtle;
function _p521SqrtCandidate(_z:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>, _x:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p521element.P521Element>):Void {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L465"
        _z.square(_x);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L466"
        {
            var _s = (1 : go.GoInt);
            while ((_s < (519 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p521.go#L467"
                _z.square(_z);
                _s++;
            };
        };
    }
