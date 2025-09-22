package _internal.golangdotorg.x.crypto.chacha20;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
import go._internal.math.bits.Bits;
import _internal.golangdotorg.x.crypto.internal.alias.Alias;
function _quarterRound(_a:go.GoUInt32, _b:go.GoUInt32, _c:go.GoUInt32, _d:go.GoUInt32):{ var _0 : go.GoUInt32; var _1 : go.GoUInt32; var _2 : go.GoUInt32; var _3 : go.GoUInt32; } {
        _a = (_a + (_b) : go.GoUInt32);
        _d = (_d ^ (_a) : go.GoUInt32);
        _d = go._internal.math.bits.Bits_rotateleft32.rotateLeft32(_d, (16 : go.GoInt));
        _c = (_c + (_d) : go.GoUInt32);
        _b = (_b ^ (_c) : go.GoUInt32);
        _b = go._internal.math.bits.Bits_rotateleft32.rotateLeft32(_b, (12 : go.GoInt));
        _a = (_a + (_b) : go.GoUInt32);
        _d = (_d ^ (_a) : go.GoUInt32);
        _d = go._internal.math.bits.Bits_rotateleft32.rotateLeft32(_d, (8 : go.GoInt));
        _c = (_c + (_d) : go.GoUInt32);
        _b = (_b ^ (_c) : go.GoUInt32);
        _b = go._internal.math.bits.Bits_rotateleft32.rotateLeft32(_b, (7 : go.GoInt));
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/chacha_generic.go#L141"
        return { _0 : _a, _1 : _b, _2 : _c, _3 : _d };
    }
