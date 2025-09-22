package go._internal.compress.flate;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.strconv.Strconv;
import go._internal.bufio.Bufio;
import go._internal.sort.Sort;
@:structInit @:using(go._internal.compress.flate.Flate_t_huffmanbitwriter_static_extension.T_huffmanBitWriter_static_extension) @:using(go._internal.compress.flate.Flate_t_huffmanbitwriter_static_extension.T_huffmanBitWriter_static_extension) class T_huffmanBitWriter {
    public var _writer : go._internal.io.Io_writer.Writer = (null : go._internal.io.Io_writer.Writer);
    public var _bits : go.GoUInt64 = 0;
    public var _nbits : go.GoUInt = 0;
    public var _bytes : go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(248, 248).__setNumber32__();
    public var _codegenFreq : go.GoArray<go.GoInt32> = new go.GoArray<go.GoInt32>(19, 19).__setNumber32__();
    public var _nbytes : go.GoInt = 0;
    public var _literalFreq : go.Slice<go.GoInt32> = (null : go.Slice<go.GoInt32>);
    public var _offsetFreq : go.Slice<go.GoInt32> = (null : go.Slice<go.GoInt32>);
    public var _codegen : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var _literalEncoding : go.Ref<go._internal.compress.flate.Flate_t_huffmanencoder.T_huffmanEncoder> = (null : go.Ref<go._internal.compress.flate.Flate_t_huffmanencoder.T_huffmanEncoder>);
    public var _offsetEncoding : go.Ref<go._internal.compress.flate.Flate_t_huffmanencoder.T_huffmanEncoder> = (null : go.Ref<go._internal.compress.flate.Flate_t_huffmanencoder.T_huffmanEncoder>);
    public var _codegenEncoding : go.Ref<go._internal.compress.flate.Flate_t_huffmanencoder.T_huffmanEncoder> = (null : go.Ref<go._internal.compress.flate.Flate_t_huffmanencoder.T_huffmanEncoder>);
    public var _err : go.Error = (null : go.Error);
    public function new(?_writer:go._internal.io.Io_writer.Writer, ?_bits:go.GoUInt64, ?_nbits:go.GoUInt, ?_bytes:go.GoArray<go.GoUInt8>, ?_codegenFreq:go.GoArray<go.GoInt32>, ?_nbytes:go.GoInt, ?_literalFreq:go.Slice<go.GoInt32>, ?_offsetFreq:go.Slice<go.GoInt32>, ?_codegen:go.Slice<go.GoUInt8>, ?_literalEncoding:go.Ref<go._internal.compress.flate.Flate_t_huffmanencoder.T_huffmanEncoder>, ?_offsetEncoding:go.Ref<go._internal.compress.flate.Flate_t_huffmanencoder.T_huffmanEncoder>, ?_codegenEncoding:go.Ref<go._internal.compress.flate.Flate_t_huffmanencoder.T_huffmanEncoder>, ?_err:go.Error) {
        if (_writer != null) this._writer = _writer;
        if (_bits != null) this._bits = _bits;
        if (_nbits != null) this._nbits = _nbits;
        if (_bytes != null) this._bytes = _bytes;
        if (_codegenFreq != null) this._codegenFreq = _codegenFreq;
        if (_nbytes != null) this._nbytes = _nbytes;
        if (_literalFreq != null) this._literalFreq = _literalFreq;
        if (_offsetFreq != null) this._offsetFreq = _offsetFreq;
        if (_codegen != null) this._codegen = _codegen;
        if (_literalEncoding != null) this._literalEncoding = _literalEncoding;
        if (_offsetEncoding != null) this._offsetEncoding = _offsetEncoding;
        if (_codegenEncoding != null) this._codegenEncoding = _codegenEncoding;
        if (_err != null) this._err = _err;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([
{ name : "_writer", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_writerdotwriter.__type__godot_internaldotiodotIo_writerdotWriter }, optional : false },
{ name : "_bits", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }, optional : false },
{ name : "_nbits", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint_kind) }, optional : false },
{ name : "_bytes", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 248) }, optional : false },
{ name : "_codegenFreq", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(int32_kind) }, 19) }, optional : false },
{ name : "_nbytes", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false },
{ name : "_literalFreq", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(int32_kind) }) }, optional : false },
{ name : "_offsetFreq", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(int32_kind) }) }, optional : false },
{ name : "_codegen", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false },
{ name : "_literalEncoding", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcompressdotflatedotflate_t_huffmanencoderdott_huffmanencoder.__type__godot_internaldotcompressdotflatedotFlate_t_huffmanencoderdotT_huffmanEncoder }) }, optional : false },
{ name : "_offsetEncoding", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcompressdotflatedotflate_t_huffmanencoderdott_huffmanencoder.__type__godot_internaldotcompressdotflatedotFlate_t_huffmanencoderdotT_huffmanEncoder }) }, optional : false },
{ name : "_codegenEncoding", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcompressdotflatedotflate_t_huffmanencoderdott_huffmanencoder.__type__godot_internaldotcompressdotflatedotFlate_t_huffmanencoderdotT_huffmanEncoder }) }, optional : false },
{ name : "_err", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError }, optional : false }])));
    public function __copy__() {
        return new T_huffmanBitWriter(
_writer,
_bits,
_nbits,
_bytes,
_codegenFreq,
_nbytes,
_literalFreq,
_offsetFreq,
_codegen,
_literalEncoding,
_offsetEncoding,
_codegenEncoding,
_err);
    }
}
