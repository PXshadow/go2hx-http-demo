package go._internal.compress.flate;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.strconv.Strconv;
import go._internal.bufio.Bufio;
import go._internal.sort.Sort;
function _offsetCode(_off:go.GoUInt32):go.GoUInt32 {
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/token.go#L90"
        if ((_off < (go._internal.compress.flate.Flate__offsetcodes._offsetCodes.length : go.GoUInt32) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/token.go#L91"
            return go._internal.compress.flate.Flate__offsetcodes._offsetCodes[(_off : go.GoInt)];
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/token.go#L93"
        if (((_off >> (7i64 : go.GoUInt64) : go.GoUInt32) < (go._internal.compress.flate.Flate__offsetcodes._offsetCodes.length : go.GoUInt32) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/token.go#L94"
            return (go._internal.compress.flate.Flate__offsetcodes._offsetCodes[((_off >> (7i64 : go.GoUInt64) : go.GoUInt32) : go.GoInt)] + (14u32 : go.GoUInt32) : go.GoUInt32);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/token.go#L96"
        return (go._internal.compress.flate.Flate__offsetcodes._offsetCodes[((_off >> (14i64 : go.GoUInt64) : go.GoUInt32) : go.GoInt)] + (28u32 : go.GoUInt32) : go.GoUInt32);
    }
