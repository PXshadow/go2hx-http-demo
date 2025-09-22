package _internal.golangdotorg.x.crypto.internal.poly1305;
import go._internal.math.bits.Bits;
import go._internal.crypto.subtle.Subtle;
import go._internal.encoding.binary.Binary;
function sum(_out:go.Ref<go.GoArray<go.GoUInt8>>, _m:go.Slice<go.GoUInt8>, _key:go.Ref<go.GoArray<go.GoUInt8>>):Void {
        var _h = _internal.golangdotorg.x.crypto.internal.poly1305.Poly1305_new_.new_(_key);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/internal/poly1305/poly1305.go#L30"
        _h.write(_m);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/internal/poly1305/poly1305.go#L31"
        _h.sum((_out.__slice__(0, (0 : go.GoInt)) : go.Slice<go.GoUInt8>));
    }
