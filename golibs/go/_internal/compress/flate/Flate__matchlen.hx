package go._internal.compress.flate;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.strconv.Strconv;
import go._internal.bufio.Bufio;
import go._internal.sort.Sort;
function _matchLen(_a:go.Slice<go.GoUInt8>, _b:go.Slice<go.GoUInt8>, _max:go.GoInt):go.GoInt {
        _a = (_a.__slice__(0, _max) : go.Slice<go.GoUInt8>);
        _b = (_b.__slice__(0, (_a.length)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L320"
        if (_a != null) for (_i => _av in _a) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L321"
            if (_b[(_i : go.GoInt)] != (_av)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L322"
                return _i;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L325"
        return _max;
    }
