package go._internal.compress.flate;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.strconv.Strconv;
import go._internal.bufio.Bufio;
import go._internal.sort.Sort;
function _load64(_b:go.Slice<go.GoUInt8>, _i:go.GoInt32):go.GoUInt64 {
        _b = (_b.__slice__(_i, (_i + (8 : go.GoInt32) : go.GoInt32), (_b.length)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflatefast.go#L33"
        return ((((((((_b[(0 : go.GoInt)] : go.GoUInt64) | ((_b[(1 : go.GoInt)] : go.GoUInt64) << (8i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64) | ((_b[(2 : go.GoInt)] : go.GoUInt64) << (16i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64) | ((_b[(3 : go.GoInt)] : go.GoUInt64) << (24i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64) | ((_b[(4 : go.GoInt)] : go.GoUInt64) << (32i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64) | ((_b[(5 : go.GoInt)] : go.GoUInt64) << (40i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64) | ((_b[(6 : go.GoInt)] : go.GoUInt64) << (48i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64) | ((_b[(7 : go.GoInt)] : go.GoUInt64) << (56i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64);
    }
