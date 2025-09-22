package go._internal.compress.flate;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.strconv.Strconv;
import go._internal.bufio.Bufio;
import go._internal.sort.Sort;
function _reverseBits(_number:go.GoUInt16, _bitLength:go.GoUInt8):go.GoUInt16 {
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_code.go#L344"
        return go._internal.math.bits.Bits_reverse16.reverse16((_number << (((16 : go.GoUInt8) - _bitLength : go.GoUInt8)) : go.GoUInt16));
    }
