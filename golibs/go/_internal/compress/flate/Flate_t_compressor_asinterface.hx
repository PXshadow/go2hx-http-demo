package go._internal.compress.flate;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.strconv.Strconv;
import go._internal.bufio.Bufio;
import go._internal.sort.Sort;
class T_compressor_asInterface {
    @:keep
    public dynamic function _close():go.Error return @:_0 __self__.value._close();
    @:keep
    public dynamic function _reset(_w:go._internal.io.Io_writer.Writer):Void @:_0 __self__.value._reset(_w);
    @:keep
    public dynamic function _init(_w:go._internal.io.Io_writer.Writer, _level:go.GoInt):go.Error return @:_0 __self__.value._init(_w, _level);
    @:keep
    public dynamic function _syncFlush():go.Error return @:_0 __self__.value._syncFlush();
    @:keep
    public dynamic function _write(_b:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value._write(_b);
    @:keep
    public dynamic function _storeHuff():Void @:_0 __self__.value._storeHuff();
    @:keep
    public dynamic function _store():Void @:_0 __self__.value._store();
    @:keep
    public dynamic function _fillStore(_b:go.Slice<go.GoUInt8>):go.GoInt return @:_0 __self__.value._fillStore(_b);
    @:keep
    public dynamic function _deflate():Void @:_0 __self__.value._deflate();
    @:keep
    public dynamic function _initDeflate():Void @:_0 __self__.value._initDeflate();
    @:keep
    public dynamic function _encSpeed():Void @:_0 __self__.value._encSpeed();
    @:keep
    public dynamic function _writeStoredBlock(_buf:go.Slice<go.GoUInt8>):go.Error return @:_0 __self__.value._writeStoredBlock(_buf);
    @:keep
    public dynamic function _findMatch(_pos:go.GoInt, _prevHead:go.GoInt, _prevLength:go.GoInt, _lookahead:go.GoInt):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : Bool; } return @:_0 __self__.value._findMatch(_pos, _prevHead, _prevLength, _lookahead);
    @:keep
    public dynamic function _fillWindow(_b:go.Slice<go.GoUInt8>):Void @:_0 __self__.value._fillWindow(_b);
    @:keep
    public dynamic function _writeBlock(_tokens:go.Slice<go._internal.compress.flate.Flate_t_token.T_token>, _index:go.GoInt):go.Error return @:_0 __self__.value._writeBlock(_tokens, _index);
    @:keep
    public dynamic function _fillDeflate(_b:go.Slice<go.GoUInt8>):go.GoInt return @:_0 __self__.value._fillDeflate(_b);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.compress.flate.Flate_t_compressorpointer.T_compressorPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
