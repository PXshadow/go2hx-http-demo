package go._internal.compress.flate;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.strconv.Strconv;
import go._internal.bufio.Bufio;
import go._internal.sort.Sort;
function _newHuffmanBitWriter(_w:go._internal.io.Io_writer.Writer):go.Ref<go._internal.compress.flate.Flate_t_huffmanbitwriter.T_huffmanBitWriter> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/huffman_bit_writer.go#L95"
        return (go.Go.setRef(({ _writer : _w, _literalFreq : (new go.Slice<go.GoInt32>((286 : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoInt32>), _offsetFreq : (new go.Slice<go.GoInt32>((30 : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoInt32>), _codegen : (new go.Slice<go.GoUInt8>((317 : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>), _literalEncoding : go._internal.compress.flate.Flate__newhuffmanencoder._newHuffmanEncoder((286 : go.GoInt)), _codegenEncoding : go._internal.compress.flate.Flate__newhuffmanencoder._newHuffmanEncoder((19 : go.GoInt)), _offsetEncoding : go._internal.compress.flate.Flate__newhuffmanencoder._newHuffmanEncoder((30 : go.GoInt)) } : go._internal.compress.flate.Flate_t_huffmanbitwriter.T_huffmanBitWriter), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcompressdotflatedotflate_t_huffmanbitwriterdott_huffmanbitwriter.__type__godot_internaldotcompressdotflatedotFlate_t_huffmanbitwriterdotT_huffmanBitWriter })) : go.Ref<go._internal.compress.flate.Flate_t_huffmanbitwriter.T_huffmanBitWriter>);
    }
