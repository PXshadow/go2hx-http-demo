package go._internal.compress.flate;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.strconv.Strconv;
import go._internal.bufio.Bufio;
import go._internal.sort.Sort;
function _generateFixedLiteralEncoding():go.Ref<go._internal.compress.flate.Flate_t_huffmanencoder.T_huffmanEncoder> {
        var _h = go._internal.compress.flate.Flate__newhuffmanencoder._newHuffmanEncoder((286 : go.GoInt));
        var _codes = (@:checkr _h ?? throw "null pointer dereference")._codes;
        var _ch:go.GoUInt16 = (0 : go.GoUInt16);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_code.go#L68"
        {
            _ch = (0 : go.GoUInt16);
            while ((_ch < (286 : go.GoUInt16) : Bool)) {
                var _bits:go.GoUInt16 = (0 : go.GoUInt16);
var _size:go.GoUInt16 = (0 : go.GoUInt16);
//"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_code.go#L71"
                if ((_ch < (144 : go.GoUInt16) : Bool)) {
                    _bits = (_ch + (48 : go.GoUInt16) : go.GoUInt16);
                    _size = (8 : go.GoUInt16);
                } else if ((_ch < (256 : go.GoUInt16) : Bool)) {
                    _bits = ((_ch + (400 : go.GoUInt16) : go.GoUInt16) - (144 : go.GoUInt16) : go.GoUInt16);
                    _size = (9 : go.GoUInt16);
                } else if ((_ch < (280 : go.GoUInt16) : Bool)) {
                    _bits = (_ch - (256 : go.GoUInt16) : go.GoUInt16);
                    _size = (7 : go.GoUInt16);
                } else {
                    _bits = ((_ch + (192 : go.GoUInt16) : go.GoUInt16) - (280 : go.GoUInt16) : go.GoUInt16);
                    _size = (8 : go.GoUInt16);
                };
_codes[(_ch : go.GoInt)] = ({ _code : go._internal.compress.flate.Flate__reversebits._reverseBits(_bits, (_size : go.GoUInt8)), _len : _size } : go._internal.compress.flate.Flate_t_hcode.T_hcode);
                _ch++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_code.go#L91"
        return _h;
    }
