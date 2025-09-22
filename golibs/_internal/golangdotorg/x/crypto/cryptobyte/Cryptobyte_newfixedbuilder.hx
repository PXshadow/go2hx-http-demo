package _internal.golangdotorg.x.crypto.cryptobyte;
import go._internal.math.big.Big;
import go._internal.fmt.Fmt;
import go._internal.encoding.asn1.Asn1;
import go._internal.errors.Errors;
import go._internal.reflect.Reflect;
import go._internal.time.Time;
function newFixedBuilder(_buffer:go.Slice<go.GoUInt8>):go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/builder.go#L47"
        return (go.Go.setRef(({ _result : _buffer, _fixedSize : true } : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_builderdotbuilder.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_builderdotBuilder })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>);
    }
