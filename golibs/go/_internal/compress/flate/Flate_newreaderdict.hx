package go._internal.compress.flate;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.strconv.Strconv;
import go._internal.bufio.Bufio;
import go._internal.sort.Sort;
function newReaderDict(_r:go._internal.io.Io_reader.Reader, _dict:go.Slice<go.GoUInt8>):go._internal.io.Io_readcloser.ReadCloser {
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L827"
        go._internal.compress.flate.Flate__fixedhuffmandecoderinit._fixedHuffmanDecoderInit();
        var _f:go._internal.compress.flate.Flate_t_decompressor.T_decompressor = ({} : go._internal.compress.flate.Flate_t_decompressor.T_decompressor);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L830"
        _f._makeReader(_r);
        _f._bits = (go.Go.setRef(new go.GoArray<go.GoInt>(316, 316).__setNumber32__(), go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, 316) })) : go.Ref<go.GoArray<go.GoInt>>);
        _f._codebits = (go.Go.setRef(new go.GoArray<go.GoInt>(19, 19).__setNumber32__(), go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, 19) })) : go.Ref<go.GoArray<go.GoInt>>);
        _f._step = @:selector_x_ident2 go._internal.compress.flate.Flate_t_decompressor_static_extension.T_decompressor_static_extension._nextBlock;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L834"
        _f._dict._init((32768 : go.GoInt), _dict);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L835"
        return go.Go.asInterface((go.Go.setRef(_f, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcompressdotflatedotflate_t_decompressordott_decompressor.__type__godot_internaldotcompressdotflatedotFlate_t_decompressordotT_decompressor })) : go.Ref<go._internal.compress.flate.Flate_t_decompressor.T_decompressor>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcompressdotflatedotflate_t_decompressordott_decompressor.__type__godot_internaldotcompressdotflatedotFlate_t_decompressordotT_decompressor }));
    }
