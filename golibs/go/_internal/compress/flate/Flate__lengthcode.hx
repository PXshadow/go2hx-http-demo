package go._internal.compress.flate;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.strconv.Strconv;
import go._internal.bufio.Bufio;
import go._internal.sort.Sort;
function _lengthCode(_len:go.GoUInt32):go.GoUInt32 {
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/token.go#L86"
        return go._internal.compress.flate.Flate__lengthcodes._lengthCodes[(_len : go.GoInt)];
    }
