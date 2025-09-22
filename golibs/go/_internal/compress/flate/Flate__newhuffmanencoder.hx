package go._internal.compress.flate;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.strconv.Strconv;
import go._internal.bufio.Bufio;
import go._internal.sort.Sort;
function _newHuffmanEncoder(_size:go.GoInt):go.Ref<go._internal.compress.flate.Flate_t_huffmanencoder.T_huffmanEncoder> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_code.go#L60"
        return (go.Go.setRef(({ _codes : (new go.Slice<go._internal.compress.flate.Flate_t_hcode.T_hcode>((_size : go.GoInt).toBasic(), 0, ...[for (i in 0 ... ((_size : go.GoInt).toBasic() > 0 ? (_size : go.GoInt).toBasic() : 0 : go.GoInt).toBasic()) ({} : go._internal.compress.flate.Flate_t_hcode.T_hcode)]) : go.Slice<go._internal.compress.flate.Flate_t_hcode.T_hcode>) } : go._internal.compress.flate.Flate_t_huffmanencoder.T_huffmanEncoder), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcompressdotflatedotflate_t_huffmanencoderdott_huffmanencoder.__type__godot_internaldotcompressdotflatedotFlate_t_huffmanencoderdotT_huffmanEncoder })) : go.Ref<go._internal.compress.flate.Flate_t_huffmanencoder.T_huffmanEncoder>);
    }
