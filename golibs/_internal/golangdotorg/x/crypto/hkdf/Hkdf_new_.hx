package _internal.golangdotorg.x.crypto.hkdf;
import go._internal.crypto.hmac.Hmac;
import go._internal.errors.Errors;
function new_(_hash:() -> go._internal.hash.Hash_hash.Hash, _secret:go.Slice<go.GoUInt8>, _salt:go.Slice<go.GoUInt8>, _info:go.Slice<go.GoUInt8>):go._internal.io.Io_reader.Reader {
        var _prk = _internal.golangdotorg.x.crypto.hkdf.Hkdf_extract.extract(_hash, _secret, _salt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/hkdf/hkdf.go#L92"
        return _internal.golangdotorg.x.crypto.hkdf.Hkdf_expand.expand(_hash, _prk, _info);
    }
