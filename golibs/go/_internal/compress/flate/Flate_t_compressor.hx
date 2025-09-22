package go._internal.compress.flate;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.strconv.Strconv;
import go._internal.bufio.Bufio;
import go._internal.sort.Sort;
@:structInit @:using(go._internal.compress.flate.Flate_t_compressor_static_extension.T_compressor_static_extension) @:using(go._internal.compress.flate.Flate_t_compressor_static_extension.T_compressor_static_extension) class T_compressor {
    @:embedded
    public var _compressionLevel : go._internal.compress.flate.Flate_t_compressionlevel.T_compressionLevel = ({} : go._internal.compress.flate.Flate_t_compressionlevel.T_compressionLevel);
    public var _w : go.Ref<go._internal.compress.flate.Flate_t_huffmanbitwriter.T_huffmanBitWriter> = (null : go.Ref<go._internal.compress.flate.Flate_t_huffmanbitwriter.T_huffmanBitWriter>);
    public var _bulkHasher : (go.Slice<go.GoUInt8>, go.Slice<go.GoUInt32>) -> Void = null;
    public var _fill : (go.Ref<go._internal.compress.flate.Flate_t_compressor.T_compressor>, go.Slice<go.GoUInt8>) -> go.GoInt = null;
    public var _step : go.Ref<go._internal.compress.flate.Flate_t_compressor.T_compressor> -> Void = null;
    public var _sync : Bool = false;
    public var _bestSpeed : go.Ref<go._internal.compress.flate.Flate_t_deflatefast.T_deflateFast> = (null : go.Ref<go._internal.compress.flate.Flate_t_deflatefast.T_deflateFast>);
    public var _chainHead : go.GoInt = 0;
    public var _hashHead : go.GoArray<go.GoUInt32> = new go.GoArray<go.GoUInt32>(131072, 131072).__setNumber32__();
    public var _hashPrev : go.GoArray<go.GoUInt32> = new go.GoArray<go.GoUInt32>(32768, 32768).__setNumber32__();
    public var _hashOffset : go.GoInt = 0;
    public var _index : go.GoInt = 0;
    public var _window : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var _windowEnd : go.GoInt = 0;
    public var _blockStart : go.GoInt = 0;
    public var _byteAvailable : Bool = false;
    public var _tokens : go.Slice<go._internal.compress.flate.Flate_t_token.T_token> = (null : go.Slice<go._internal.compress.flate.Flate_t_token.T_token>);
    public var _length : go.GoInt = 0;
    public var _offset : go.GoInt = 0;
    public var _maxInsertIndex : go.GoInt = 0;
    public var _err : go.Error = (null : go.Error);
    public var _hashMatch : go.GoArray<go.GoUInt32> = new go.GoArray<go.GoUInt32>(257, 257).__setNumber32__();
    public function new(?_compressionLevel:go._internal.compress.flate.Flate_t_compressionlevel.T_compressionLevel, ?_w:go.Ref<go._internal.compress.flate.Flate_t_huffmanbitwriter.T_huffmanBitWriter>, ?_bulkHasher:(go.Slice<go.GoUInt8>, go.Slice<go.GoUInt32>) -> Void, ?_fill:(go.Ref<go._internal.compress.flate.Flate_t_compressor.T_compressor>, go.Slice<go.GoUInt8>) -> go.GoInt, ?_step:go.Ref<go._internal.compress.flate.Flate_t_compressor.T_compressor> -> Void, ?_sync:Bool, ?_bestSpeed:go.Ref<go._internal.compress.flate.Flate_t_deflatefast.T_deflateFast>, ?_chainHead:go.GoInt, ?_hashHead:go.GoArray<go.GoUInt32>, ?_hashPrev:go.GoArray<go.GoUInt32>, ?_hashOffset:go.GoInt, ?_index:go.GoInt, ?_window:go.Slice<go.GoUInt8>, ?_windowEnd:go.GoInt, ?_blockStart:go.GoInt, ?_byteAvailable:Bool, ?_tokens:go.Slice<go._internal.compress.flate.Flate_t_token.T_token>, ?_length:go.GoInt, ?_offset:go.GoInt, ?_maxInsertIndex:go.GoInt, ?_err:go.Error, ?_hashMatch:go.GoArray<go.GoUInt32>) {
        if (_compressionLevel != null) this._compressionLevel = _compressionLevel;
        if (_w != null) this._w = _w;
        if (_bulkHasher != null) this._bulkHasher = _bulkHasher;
        if (_fill != null) this._fill = _fill;
        if (_step != null) this._step = _step;
        if (_sync != null) this._sync = _sync;
        if (_bestSpeed != null) this._bestSpeed = _bestSpeed;
        if (_chainHead != null) this._chainHead = _chainHead;
        if (_hashHead != null) this._hashHead = _hashHead;
        if (_hashPrev != null) this._hashPrev = _hashPrev;
        if (_hashOffset != null) this._hashOffset = _hashOffset;
        if (_index != null) this._index = _index;
        if (_window != null) this._window = _window;
        if (_windowEnd != null) this._windowEnd = _windowEnd;
        if (_blockStart != null) this._blockStart = _blockStart;
        if (_byteAvailable != null) this._byteAvailable = _byteAvailable;
        if (_tokens != null) this._tokens = _tokens;
        if (_length != null) this._length = _length;
        if (_offset != null) this._offset = _offset;
        if (_maxInsertIndex != null) this._maxInsertIndex = _maxInsertIndex;
        if (_err != null) this._err = _err;
        if (_hashMatch != null) this._hashMatch = _hashMatch;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([
{ name : "_compressionLevel", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcompressdotflatedotflate_t_compressionleveldott_compressionlevel.__type__godot_internaldotcompressdotflatedotFlate_t_compressionleveldotT_compressionLevel }, optional : false },
{ name : "_w", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcompressdotflatedotflate_t_huffmanbitwriterdott_huffmanbitwriter.__type__godot_internaldotcompressdotflatedotFlate_t_huffmanbitwriterdotT_huffmanBitWriter }) }, optional : false },
{ name : "_bulkHasher", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }), go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) })] }, { get : () -> [] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false },
{ name : "_fill", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcompressdotflatedotflate_t_compressordott_compressor.__type__godot_internaldotcompressdotflatedotFlate_t_compressordotT_compressor }), go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) })] }, { get : () -> [go._internal.internal.reflect.GoType.basic(int_kind)] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false },
{ name : "_step", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcompressdotflatedotflate_t_compressordott_compressor.__type__godot_internaldotcompressdotflatedotFlate_t_compressordotT_compressor })] }, { get : () -> [] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false },
{ name : "_sync", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_bestSpeed", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcompressdotflatedotflate_t_deflatefastdott_deflatefast.__type__godot_internaldotcompressdotflatedotFlate_t_deflatefastdotT_deflateFast }) }, optional : false },
{ name : "_chainHead", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false },
{ name : "_hashHead", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, 131072) }, optional : false },
{ name : "_hashPrev", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, 32768) }, optional : false },
{ name : "_hashOffset", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false },
{ name : "_index", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false },
{ name : "_window", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false },
{ name : "_windowEnd", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false },
{ name : "_blockStart", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false },
{ name : "_byteAvailable", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_tokens", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcompressdotflatedotflate_t_tokendott_token.__type__godot_internaldotcompressdotflatedotFlate_t_tokendotT_token }) }, optional : false },
{ name : "_length", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false },
{ name : "_offset", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false },
{ name : "_maxInsertIndex", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false },
{ name : "_err", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError }, optional : false },
{ name : "_hashMatch", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, 257) }, optional : false }])));
    public function __copy__() {
        return new T_compressor(
_compressionLevel,
_w,
_bulkHasher,
_fill,
_step,
_sync,
_bestSpeed,
_chainHead,
_hashHead,
_hashPrev,
_hashOffset,
_index,
_window,
_windowEnd,
_blockStart,
_byteAvailable,
_tokens,
_length,
_offset,
_maxInsertIndex,
_err,
_hashMatch);
    }
}
