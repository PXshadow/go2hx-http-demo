package _internal.golangdotorg.x.crypto.cryptobyte;
import go._internal.math.big.Big;
import go._internal.fmt.Fmt;
import go._internal.encoding.asn1.Asn1;
import go._internal.errors.Errors;
import go._internal.reflect.Reflect;
import go._internal.time.Time;
function _isValidOID(_oid:go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L164"
        if (((_oid.length) < (2 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L165"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L168"
        if (((_oid[(0 : go.GoInt)] > (2 : go.GoInt) : Bool) || (((_oid[(0 : go.GoInt)] <= (1 : go.GoInt) : Bool) && (_oid[(1 : go.GoInt)] >= (40 : go.GoInt) : Bool) : Bool)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L169"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L172"
        if (_oid != null) for (__0 => _v in _oid) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L173"
            if ((_v < (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L174"
                return false;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L178"
        return true;
    }
