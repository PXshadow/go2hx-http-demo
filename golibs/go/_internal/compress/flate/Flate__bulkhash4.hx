package go._internal.compress.flate;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.strconv.Strconv;
import go._internal.bufio.Bufio;
import go._internal.sort.Sort;
function _bulkHash4(_b:go.Slice<go.GoUInt8>, _dst:go.Slice<go.GoUInt32>):Void {
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L302"
        if (((_b.length) < (4 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L303"
            return;
        };
        var _hb = ((((_b[(3 : go.GoInt)] : go.GoUInt32) | ((_b[(2 : go.GoInt)] : go.GoUInt32) << (8i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt32) | ((_b[(1 : go.GoInt)] : go.GoUInt32) << (16i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt32) | ((_b[(0 : go.GoInt)] : go.GoUInt32) << (24i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt32);
        _dst[(0 : go.GoInt)] = (((_hb * (506832829u32 : go.GoUInt32) : go.GoUInt32)) >> (15i64 : go.GoUInt64) : go.GoUInt32);
        var _end = (((_b.length) - (4 : go.GoInt) : go.GoInt) + (1 : go.GoInt) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L308"
        {
            var _i = (1 : go.GoInt);
            while ((_i < _end : Bool)) {
                _hb = (((_hb << (8i64 : go.GoUInt64) : go.GoUInt32)) | (_b[(_i + (3 : go.GoInt) : go.GoInt)] : go.GoUInt32) : go.GoUInt32);
_dst[(_i : go.GoInt)] = (((_hb * (506832829u32 : go.GoUInt32) : go.GoUInt32)) >> (15i64 : go.GoUInt64) : go.GoUInt32);
                _i++;
            };
        };
    }
