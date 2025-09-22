package go._internal.compress.flate;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.strconv.Strconv;
import go._internal.bufio.Bufio;
import go._internal.sort.Sort;
function _emitLiteral(_dst:go.Slice<go._internal.compress.flate.Flate_t_token.T_token>, _lit:go.Slice<go.GoUInt8>):go.Slice<go._internal.compress.flate.Flate_t_token.T_token> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflatefast.go#L202"
        if (_lit != null) for (__0 => _v in _lit) {
            _dst = (_dst.__append__(go._internal.compress.flate.Flate__literaltoken._literalToken((_v : go.GoUInt32))) : go.Slice<go._internal.compress.flate.Flate_t_token.T_token>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflatefast.go#L205"
        return _dst;
    }
