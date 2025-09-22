package go._internal.compress.flate;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.strconv.Strconv;
import go._internal.bufio.Bufio;
import go._internal.sort.Sort;
function _generateFixedOffsetEncoding():go.Ref<go._internal.compress.flate.Flate_t_huffmanencoder.T_huffmanEncoder> {
        var _h = go._internal.compress.flate.Flate__newhuffmanencoder._newHuffmanEncoder((30 : go.GoInt));
        var _codes = (@:checkr _h ?? throw "null pointer dereference")._codes;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_code.go#L97"
        if (_codes != null) for (_ch => _ in _codes) {
            _codes[(_ch : go.GoInt)] = ({ _code : go._internal.compress.flate.Flate__reversebits._reverseBits((_ch : go.GoUInt16), (5 : go.GoUInt8)), _len : (5 : go.GoUInt16) } : go._internal.compress.flate.Flate_t_hcode.T_hcode);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_code.go#L100"
        return _h;
    }
