package _internal.golangdotorg.x.crypto.cryptobyte;
import go._internal.math.big.Big;
import go._internal.fmt.Fmt;
import go._internal.encoding.asn1.Asn1;
import go._internal.errors.Errors;
import go._internal.reflect.Reflect;
import go._internal.time.Time;
function _asn1Signed(_out:go.Pointer<go.GoInt64>, _n:go.Slice<go.GoUInt8>):Bool {
        var _length = (_n.length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L360"
        if ((_length > (8 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L361"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L363"
        {
            var _i = (0 : go.GoInt);
            while ((_i < _length : Bool)) {
                _out.value = (_out.value << ((8i64 : go.GoUInt64)) : go.GoInt64);
_out.value = (_out.value | ((_n[(_i : go.GoInt)] : go.GoInt64)) : go.GoInt64);
                _i++;
            };
        };
        _out.value = (_out.value << (((64 : go.GoUInt8) - ((_length : go.GoUInt8) * (8 : go.GoUInt8) : go.GoUInt8) : go.GoUInt8)) : go.GoInt64);
        _out.value = (_out.value >> (((64 : go.GoUInt8) - ((_length : go.GoUInt8) * (8 : go.GoUInt8) : go.GoUInt8) : go.GoUInt8)) : go.GoInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L370"
        return true;
    }
