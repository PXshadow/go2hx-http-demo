package _internal.golangdotorg.x.crypto.cryptobyte;
import go._internal.math.big.Big;
import go._internal.fmt.Fmt;
import go._internal.encoding.asn1.Asn1;
import go._internal.errors.Errors;
import go._internal.reflect.Reflect;
import go._internal.time.Time;
function _asn1Unsigned(_out:go.Pointer<go.GoUInt64>, _n:go.Slice<go.GoUInt8>):Bool {
        var _length = (_n.length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L383"
        if (((_length > (9 : go.GoInt) : Bool) || (_length == ((9 : go.GoInt)) && _n[(0 : go.GoInt)] != ((0 : go.GoUInt8)) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L385"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L387"
        if ((_n[(0 : go.GoInt)] & (128 : go.GoUInt8) : go.GoUInt8) != ((0 : go.GoUInt8))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L389"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L391"
        {
            var _i = (0 : go.GoInt);
            while ((_i < _length : Bool)) {
                _out.value = (_out.value << ((8i64 : go.GoUInt64)) : go.GoUInt64);
_out.value = (_out.value | ((_n[(_i : go.GoInt)] : go.GoUInt64)) : go.GoUInt64);
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L395"
        return true;
    }
