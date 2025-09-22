package _internal.golangdotorg.x.crypto.hkdf;
import go._internal.crypto.hmac.Hmac;
import go._internal.errors.Errors;
function expand(_hash:() -> go._internal.hash.Hash_hash.Hash, _pseudorandomKey:go.Slice<go.GoUInt8>, _info:go.Slice<go.GoUInt8>):go._internal.io.Io_reader.Reader {
        var _expander = (go._internal.crypto.hmac.Hmac_new_.new_(_hash, _pseudorandomKey) : go._internal.hash.Hash_hash.Hash);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/hkdf/hkdf.go#L85"
        return go.Go.asInterface((go.Go.setRef((new _internal.golangdotorg.x.crypto.hkdf.Hkdf_t_hkdf.T_hkdf(_expander, _expander.size(), _info, (1 : go.GoUInt8), (null : go.Slice<go.GoUInt8>), (null : go.Slice<go.GoUInt8>)) : _internal.golangdotorg.x.crypto.hkdf.Hkdf_t_hkdf.T_hkdf), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodothkdfdothkdf_t_hkdfdott_hkdf.__type___internaldotgolangdotorgdotxdotcryptodothkdfdotHkdf_t_hkdfdotT_hkdf })) : go.Ref<_internal.golangdotorg.x.crypto.hkdf.Hkdf_t_hkdf.T_hkdf>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodothkdfdothkdf_t_hkdfdott_hkdf.__type___internaldotgolangdotorgdotxdotcryptodothkdfdotHkdf_t_hkdfdotT_hkdf }));
    }
