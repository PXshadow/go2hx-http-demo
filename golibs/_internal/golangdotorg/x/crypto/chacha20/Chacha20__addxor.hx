package _internal.golangdotorg.x.crypto.chacha20;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
import go._internal.math.bits.Bits;
import _internal.golangdotorg.x.crypto.internal.alias.Alias;
function _addXor(_dst:go.Slice<go.GoUInt8>, _src:go.Slice<go.GoUInt8>, _a:go.GoUInt32, _b:go.GoUInt32):Void {
        {
            _src[(3 : go.GoInt)];
            _dst[(3 : go.GoInt)];
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/xor.go#L20"
        if (false) {
            var _v = (_src[(0 : go.GoInt)] : go.GoUInt32);
            _v = (_v | (((_src[(1 : go.GoInt)] : go.GoUInt32) << (8i64 : go.GoUInt64) : go.GoUInt32)) : go.GoUInt32);
            _v = (_v | (((_src[(2 : go.GoInt)] : go.GoUInt32) << (16i64 : go.GoUInt64) : go.GoUInt32)) : go.GoUInt32);
            _v = (_v | (((_src[(3 : go.GoInt)] : go.GoUInt32) << (24i64 : go.GoUInt64) : go.GoUInt32)) : go.GoUInt32);
            _v = (_v ^ ((_a + _b : go.GoUInt32)) : go.GoUInt32);
            _dst[(0 : go.GoInt)] = (_v : go.GoUInt8);
            _dst[(1 : go.GoInt)] = ((_v >> (8i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt8);
            _dst[(2 : go.GoInt)] = ((_v >> (16i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt8);
            _dst[(3 : go.GoInt)] = ((_v >> (24i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt8);
        } else {
            _a = (_a + (_b) : go.GoUInt32);
            _dst[(0 : go.GoInt)] = (_src[(0 : go.GoInt)] ^ (_a : go.GoUInt8) : go.GoUInt8);
            _dst[(1 : go.GoInt)] = (_src[(1 : go.GoInt)] ^ ((_a >> (8i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt8) : go.GoUInt8);
            _dst[(2 : go.GoInt)] = (_src[(2 : go.GoInt)] ^ ((_a >> (16i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt8) : go.GoUInt8);
            _dst[(3 : go.GoInt)] = (_src[(3 : go.GoInt)] ^ ((_a >> (24i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt8) : go.GoUInt8);
        };
    }
