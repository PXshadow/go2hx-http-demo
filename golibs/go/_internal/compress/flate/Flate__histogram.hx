package go._internal.compress.flate;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.strconv.Strconv;
import go._internal.bufio.Bufio;
import go._internal.sort.Sort;
function _histogram(_b:go.Slice<go.GoUInt8>, _h:go.Slice<go.GoInt32>):Void {
        _h = (_h.__slice__(0, (256 : go.GoInt)) : go.Slice<go.GoInt32>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L698"
        if (_b != null) for (__0 => _t in _b) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L699"
            _h[(_t : go.GoInt)]++;
        };
    }
