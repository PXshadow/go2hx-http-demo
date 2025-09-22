package go._internal.compress.flate;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.strconv.Strconv;
import go._internal.bufio.Bufio;
import go._internal.sort.Sort;
function _hash4(_b:go.Slice<go.GoUInt8>):go.GoUInt32 {
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L296"
        return ((((((((_b[(3 : go.GoInt)] : go.GoUInt32) | ((_b[(2 : go.GoInt)] : go.GoUInt32) << (8i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt32) | ((_b[(1 : go.GoInt)] : go.GoUInt32) << (16i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt32) | ((_b[(0 : go.GoInt)] : go.GoUInt32) << (24i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt32)) * (506832829u32 : go.GoUInt32) : go.GoUInt32)) >> (15i64 : go.GoUInt64) : go.GoUInt32);
    }
