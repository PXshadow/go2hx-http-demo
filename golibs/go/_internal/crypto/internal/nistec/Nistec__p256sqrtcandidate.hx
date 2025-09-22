package go._internal.crypto.internal.nistec;
import go._internal.errors.Errors;
import go._internal.crypto.subtle.Subtle;
function _p256SqrtCandidate(_z:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>, _x:go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>):Void {
        var _t0 = (go.Go.setRef(({} : go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotinternaldotnistecdotfiatdotfiat_p256elementdotp256element.__type__godot_internaldotcryptodotinternaldotnistecdotfiatdotFiat_p256elementdotP256Element })) : go.Ref<go._internal.crypto.internal.nistec.fiat.Fiat_p256element.P256Element>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L476"
        _z.square(_x);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L477"
        _z.mul(_x, _z);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L478"
        _t0.square(_z);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L479"
        {
            var _s = (1 : go.GoInt);
            while ((_s < (2 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L480"
                _t0.square(_t0);
                _s++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L482"
        _z.mul(_z, _t0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L483"
        _t0.square(_z);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L484"
        {
            var _s = (1 : go.GoInt);
            while ((_s < (4 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L485"
                _t0.square(_t0);
                _s++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L487"
        _z.mul(_z, _t0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L488"
        _t0.square(_z);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L489"
        {
            var _s = (1 : go.GoInt);
            while ((_s < (8 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L490"
                _t0.square(_t0);
                _s++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L492"
        _z.mul(_z, _t0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L493"
        _t0.square(_z);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L494"
        {
            var _s = (1 : go.GoInt);
            while ((_s < (16 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L495"
                _t0.square(_t0);
                _s++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L497"
        _z.mul(_z, _t0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L498"
        {
            var _s = (0 : go.GoInt);
            while ((_s < (32 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L499"
                _z.square(_z);
                _s++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L501"
        _z.mul(_x, _z);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L502"
        {
            var _s = (0 : go.GoInt);
            while ((_s < (96 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L503"
                _z.square(_z);
                _s++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L505"
        _z.mul(_x, _z);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L506"
        {
            var _s = (0 : go.GoInt);
            while ((_s < (94 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/nistec/p256.go#L507"
                _z.square(_z);
                _s++;
            };
        };
    }
