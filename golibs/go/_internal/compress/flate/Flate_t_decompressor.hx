package go._internal.compress.flate;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.strconv.Strconv;
import go._internal.bufio.Bufio;
import go._internal.sort.Sort;
@:structInit @:using(go._internal.compress.flate.Flate_t_decompressor_static_extension.T_decompressor_static_extension) @:using(go._internal.compress.flate.Flate_t_decompressor_static_extension.T_decompressor_static_extension) class T_decompressor {
    public var _r : go._internal.compress.flate.Flate_reader.Reader = (null : go._internal.compress.flate.Flate_reader.Reader);
    public var _rBuf : go.Ref<go._internal.bufio.Bufio_reader.Reader> = (null : go.Ref<go._internal.bufio.Bufio_reader.Reader>);
    public var _roffset : go.GoInt64 = 0;
    public var _b : go.GoUInt32 = 0;
    public var _nb : go.GoUInt = 0;
    public var _h1 : go._internal.compress.flate.Flate_t_huffmandecoder.T_huffmanDecoder = ({} : go._internal.compress.flate.Flate_t_huffmandecoder.T_huffmanDecoder);
    public var _h2 : go._internal.compress.flate.Flate_t_huffmandecoder.T_huffmanDecoder = ({} : go._internal.compress.flate.Flate_t_huffmandecoder.T_huffmanDecoder);
    public var _bits : go.Ref<go.GoArray<go.GoInt>> = new go.GoArray<go.GoInt>(316, 316).__setNumber32__().__setNil__();
    public var _codebits : go.Ref<go.GoArray<go.GoInt>> = new go.GoArray<go.GoInt>(19, 19).__setNumber32__().__setNil__();
    public var _dict : go._internal.compress.flate.Flate_t_dictdecoder.T_dictDecoder = ({} : go._internal.compress.flate.Flate_t_dictdecoder.T_dictDecoder);
    public var _buf : go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(4, 4).__setNumber32__();
    public var _step : go.Ref<go._internal.compress.flate.Flate_t_decompressor.T_decompressor> -> Void = null;
    public var _stepState : go.GoInt = 0;
    public var _final : Bool = false;
    public var _err : go.Error = (null : go.Error);
    public var _toRead : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var _hl : go.Ref<go._internal.compress.flate.Flate_t_huffmandecoder.T_huffmanDecoder> = (null : go.Ref<go._internal.compress.flate.Flate_t_huffmandecoder.T_huffmanDecoder>);
    public var _hd : go.Ref<go._internal.compress.flate.Flate_t_huffmandecoder.T_huffmanDecoder> = (null : go.Ref<go._internal.compress.flate.Flate_t_huffmandecoder.T_huffmanDecoder>);
    public var _copyLen : go.GoInt = 0;
    public var _copyDist : go.GoInt = 0;
    public function new(?_r:go._internal.compress.flate.Flate_reader.Reader, ?_rBuf:go.Ref<go._internal.bufio.Bufio_reader.Reader>, ?_roffset:go.GoInt64, ?_b:go.GoUInt32, ?_nb:go.GoUInt, ?_h1:go._internal.compress.flate.Flate_t_huffmandecoder.T_huffmanDecoder, ?_h2:go._internal.compress.flate.Flate_t_huffmandecoder.T_huffmanDecoder, ?_bits:go.Ref<go.GoArray<go.GoInt>>, ?_codebits:go.Ref<go.GoArray<go.GoInt>>, ?_dict:go._internal.compress.flate.Flate_t_dictdecoder.T_dictDecoder, ?_buf:go.GoArray<go.GoUInt8>, ?_step:go.Ref<go._internal.compress.flate.Flate_t_decompressor.T_decompressor> -> Void, ?_stepState:go.GoInt, ?_final:Bool, ?_err:go.Error, ?_toRead:go.Slice<go.GoUInt8>, ?_hl:go.Ref<go._internal.compress.flate.Flate_t_huffmandecoder.T_huffmanDecoder>, ?_hd:go.Ref<go._internal.compress.flate.Flate_t_huffmandecoder.T_huffmanDecoder>, ?_copyLen:go.GoInt, ?_copyDist:go.GoInt) {
        if (_r != null) this._r = _r;
        if (_rBuf != null) this._rBuf = _rBuf;
        if (_roffset != null) this._roffset = _roffset;
        if (_b != null) this._b = _b;
        if (_nb != null) this._nb = _nb;
        if (_h1 != null) this._h1 = _h1;
        if (_h2 != null) this._h2 = _h2;
        if (_bits != null) this._bits = _bits;
        if (_codebits != null) this._codebits = _codebits;
        if (_dict != null) this._dict = _dict;
        if (_buf != null) this._buf = _buf;
        if (_step != null) this._step = _step;
        if (_stepState != null) this._stepState = _stepState;
        if (_final != null) this._final = _final;
        if (_err != null) this._err = _err;
        if (_toRead != null) this._toRead = _toRead;
        if (_hl != null) this._hl = _hl;
        if (_hd != null) this._hd = _hd;
        if (_copyLen != null) this._copyLen = _copyLen;
        if (_copyDist != null) this._copyDist = _copyDist;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([
{ name : "_r", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcompressdotflatedotflate_readerdotreader.__type__godot_internaldotcompressdotflatedotFlate_readerdotReader }, optional : false },
{ name : "_rBuf", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbufiodotbufio_readerdotreader.__type__godot_internaldotbufiodotBufio_readerdotReader }) }, optional : false },
{ name : "_roffset", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int64_kind) }, optional : false },
{ name : "_b", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false },
{ name : "_nb", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint_kind) }, optional : false },
{ name : "_h1", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcompressdotflatedotflate_t_huffmandecoderdott_huffmandecoder.__type__godot_internaldotcompressdotflatedotFlate_t_huffmandecoderdotT_huffmanDecoder }, optional : false },
{ name : "_h2", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcompressdotflatedotflate_t_huffmandecoderdott_huffmandecoder.__type__godot_internaldotcompressdotflatedotFlate_t_huffmandecoderdotT_huffmanDecoder }, optional : false },
{ name : "_bits", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, 316) }) }, optional : false },
{ name : "_codebits", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, 19) }) }, optional : false },
{ name : "_dict", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcompressdotflatedotflate_t_dictdecoderdott_dictdecoder.__type__godot_internaldotcompressdotflatedotFlate_t_dictdecoderdotT_dictDecoder }, optional : false },
{ name : "_buf", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 4) }, optional : false },
{ name : "_step", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcompressdotflatedotflate_t_decompressordott_decompressor.__type__godot_internaldotcompressdotflatedotFlate_t_decompressordotT_decompressor })] }, { get : () -> [] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false },
{ name : "_stepState", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false },
{ name : "_final", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_err", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError }, optional : false },
{ name : "_toRead", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false },
{ name : "_hl", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcompressdotflatedotflate_t_huffmandecoderdott_huffmandecoder.__type__godot_internaldotcompressdotflatedotFlate_t_huffmandecoderdotT_huffmanDecoder }) }, optional : false },
{ name : "_hd", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcompressdotflatedotflate_t_huffmandecoderdott_huffmandecoder.__type__godot_internaldotcompressdotflatedotFlate_t_huffmandecoderdotT_huffmanDecoder }) }, optional : false },
{ name : "_copyLen", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false },
{ name : "_copyDist", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }])));
    public function __copy__() {
        return new T_decompressor(
_r,
_rBuf,
_roffset,
_b,
_nb,
_h1,
_h2,
_bits,
_codebits,
_dict,
_buf,
_step,
_stepState,
_final,
_err,
_toRead,
_hl,
_hd,
_copyLen,
_copyDist);
    }
}
