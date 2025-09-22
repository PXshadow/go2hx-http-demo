package _internal.golangdotorg.x.crypto.internal.poly1305;
import go._internal.math.bits.Bits;
import go._internal.crypto.subtle.Subtle;
import go._internal.encoding.binary.Binary;
function verify(_mac:go.Ref<go.GoArray<go.GoUInt8>>, _m:go.Slice<go.GoUInt8>, _key:go.Ref<go.GoArray<go.GoUInt8>>):Bool {
        var _tmp:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(16, 16).__setNumber32__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/internal/poly1305/poly1305.go#L37"
        _internal.golangdotorg.x.crypto.internal.poly1305.Poly1305_sum.sum((go.Go.setRef(_tmp, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 16) })) : go.Ref<go.GoArray<go.GoUInt8>>), _m, _key);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/internal/poly1305/poly1305.go#L38"
        return go._internal.crypto.subtle.Subtle_constanttimecompare.constantTimeCompare((_tmp.__slice__(0) : go.Slice<go.GoUInt8>), (_mac.__slice__(0) : go.Slice<go.GoUInt8>)) == ((1 : go.GoInt));
    }
