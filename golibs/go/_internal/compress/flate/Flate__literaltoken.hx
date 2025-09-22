package go._internal.compress.flate;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.strconv.Strconv;
import go._internal.bufio.Bufio;
import go._internal.sort.Sort;
function _literalToken(_literal:go.GoUInt32):go._internal.compress.flate.Flate_t_token.T_token {
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/token.go#L71"
        return (((0u32 : go.GoUInt32) + _literal : go.GoUInt32) : go._internal.compress.flate.Flate_t_token.T_token);
    }
