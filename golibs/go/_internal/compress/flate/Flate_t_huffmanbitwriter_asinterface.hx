package go._internal.compress.flate;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.strconv.Strconv;
import go._internal.bufio.Bufio;
import go._internal.sort.Sort;
class T_huffmanBitWriter_asInterface {
    @:keep
    public dynamic function _writeBlockHuff(_eof:Bool, _input:go.Slice<go.GoUInt8>):Void @:_0 __self__.value._writeBlockHuff(_eof, _input);
    @:keep
    public dynamic function _writeTokens(_tokens:go.Slice<go._internal.compress.flate.Flate_t_token.T_token>, _leCodes:go.Slice<go._internal.compress.flate.Flate_t_hcode.T_hcode>, _oeCodes:go.Slice<go._internal.compress.flate.Flate_t_hcode.T_hcode>):Void @:_0 __self__.value._writeTokens(_tokens, _leCodes, _oeCodes);
    @:keep
    public dynamic function _indexTokens(_tokens:go.Slice<go._internal.compress.flate.Flate_t_token.T_token>):{ var _0 : go.GoInt; var _1 : go.GoInt; } return @:_0 __self__.value._indexTokens(_tokens);
    @:keep
    public dynamic function _writeBlockDynamic(_tokens:go.Slice<go._internal.compress.flate.Flate_t_token.T_token>, _eof:Bool, _input:go.Slice<go.GoUInt8>):Void @:_0 __self__.value._writeBlockDynamic(_tokens, _eof, _input);
    @:keep
    public dynamic function _writeBlock(_tokens:go.Slice<go._internal.compress.flate.Flate_t_token.T_token>, _eof:Bool, _input:go.Slice<go.GoUInt8>):Void @:_0 __self__.value._writeBlock(_tokens, _eof, _input);
    @:keep
    public dynamic function _writeFixedHeader(_isEof:Bool):Void @:_0 __self__.value._writeFixedHeader(_isEof);
    @:keep
    public dynamic function _writeStoredHeader(_length:go.GoInt, _isEof:Bool):Void @:_0 __self__.value._writeStoredHeader(_length, _isEof);
    @:keep
    public dynamic function _writeDynamicHeader(_numLiterals:go.GoInt, _numOffsets:go.GoInt, _numCodegens:go.GoInt, _isEof:Bool):Void @:_0 __self__.value._writeDynamicHeader(_numLiterals, _numOffsets, _numCodegens, _isEof);
    @:keep
    public dynamic function _writeCode(_c:go._internal.compress.flate.Flate_t_hcode.T_hcode):Void @:_0 __self__.value._writeCode(_c);
    @:keep
    public dynamic function _storedSize(_in:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : Bool; } return @:_0 __self__.value._storedSize(_in);
    @:keep
    public dynamic function _fixedSize(_extraBits:go.GoInt):go.GoInt return @:_0 __self__.value._fixedSize(_extraBits);
    @:keep
    public dynamic function _dynamicSize(_litEnc:go.Ref<go._internal.compress.flate.Flate_t_huffmanencoder.T_huffmanEncoder>, _offEnc:go.Ref<go._internal.compress.flate.Flate_t_huffmanencoder.T_huffmanEncoder>, _extraBits:go.GoInt):{ var _0 : go.GoInt; var _1 : go.GoInt; } return @:_0 __self__.value._dynamicSize(_litEnc, _offEnc, _extraBits);
    @:keep
    public dynamic function _generateCodegen(_numLiterals:go.GoInt, _numOffsets:go.GoInt, _litEnc:go.Ref<go._internal.compress.flate.Flate_t_huffmanencoder.T_huffmanEncoder>, _offEnc:go.Ref<go._internal.compress.flate.Flate_t_huffmanencoder.T_huffmanEncoder>):Void @:_0 __self__.value._generateCodegen(_numLiterals, _numOffsets, _litEnc, _offEnc);
    @:keep
    public dynamic function _writeBytes(_bytes:go.Slice<go.GoUInt8>):Void @:_0 __self__.value._writeBytes(_bytes);
    @:keep
    public dynamic function _writeBits(_b:go.GoInt32, _nb:go.GoUInt):Void @:_0 __self__.value._writeBits(_b, _nb);
    @:keep
    public dynamic function _write(_b:go.Slice<go.GoUInt8>):Void @:_0 __self__.value._write(_b);
    @:keep
    public dynamic function _flush():Void @:_0 __self__.value._flush();
    @:keep
    public dynamic function _reset(_writer:go._internal.io.Io_writer.Writer):Void @:_0 __self__.value._reset(_writer);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.compress.flate.Flate_t_huffmanbitwriterpointer.T_huffmanBitWriterPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
