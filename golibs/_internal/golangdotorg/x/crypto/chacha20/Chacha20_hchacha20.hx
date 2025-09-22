package _internal.golangdotorg.x.crypto.chacha20;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
import go._internal.math.bits.Bits;
import _internal.golangdotorg.x.crypto.internal.alias.Alias;
function hChaCha20(_key:go.Slice<go.GoUInt8>, _nonce:go.Slice<go.GoUInt8>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        var _out = (new go.Slice<go.GoUInt8>((32 : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/chacha_generic.go#L349"
        return _internal.golangdotorg.x.crypto.chacha20.Chacha20__hchacha20._hChaCha20(_out, _key, _nonce);
    }
