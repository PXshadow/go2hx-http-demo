package go._internal.crypto.hmac;
import go._internal.crypto.internal.boring.Boring;
import go._internal.crypto.subtle.Subtle;
function equal(_mac1:go.Slice<go.GoUInt8>, _mac2:go.Slice<go.GoUInt8>):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/hmac/hmac.go#L179"
        return go._internal.crypto.subtle.Subtle_constanttimecompare.constantTimeCompare(_mac1, _mac2) == ((1 : go.GoInt));
    }
