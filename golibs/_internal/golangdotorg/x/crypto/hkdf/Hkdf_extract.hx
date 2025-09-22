package _internal.golangdotorg.x.crypto.hkdf;
import go._internal.crypto.hmac.Hmac;
import go._internal.errors.Errors;
function extract(_hash:() -> go._internal.hash.Hash_hash.Hash, _secret:go.Slice<go.GoUInt8>, _salt:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/hkdf/hkdf.go#L27"
        if (_salt == null) {
            _salt = (new go.Slice<go.GoUInt8>((_hash().size() : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        };
        var _extractor = (go._internal.crypto.hmac.Hmac_new_.new_(_hash, _salt) : go._internal.hash.Hash_hash.Hash);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/hkdf/hkdf.go#L31"
        _extractor.write(_secret);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/hkdf/hkdf.go#L32"
        return _extractor.sum((null : go.Slice<go.GoUInt8>));
    }
