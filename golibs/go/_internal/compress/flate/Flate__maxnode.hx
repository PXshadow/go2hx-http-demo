package go._internal.compress.flate;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.strconv.Strconv;
import go._internal.bufio.Bufio;
import go._internal.sort.Sort;
function _maxNode():go._internal.compress.flate.Flate_t_literalnode.T_literalNode {
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_code.go#L57"
        return (new go._internal.compress.flate.Flate_t_literalnode.T_literalNode((65535 : go.GoUInt16), (2147483647 : go.GoInt32)) : go._internal.compress.flate.Flate_t_literalnode.T_literalNode);
    }
