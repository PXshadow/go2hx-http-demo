package _internal.golangdotorg.x.net.http2.hpack;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
class Decoder_asInterface {
    @:keep
    public dynamic function _decodeString(_u:_internal.golangdotorg.x.net.http2.hpack.Hpack_t_undecodedstring.T_undecodedString):{ var _0 : go.GoString; var _1 : go.Error; } return @:_0 __self__.value._decodeString(_u);
    @:keep
    public dynamic function _readString(_p:go.Slice<go.GoUInt8>):{ var _0 : _internal.golangdotorg.x.net.http2.hpack.Hpack_t_undecodedstring.T_undecodedString; var _1 : go.Slice<go.GoUInt8>; var _2 : go.Error; } return @:_0 __self__.value._readString(_p);
    @:keep
    public dynamic function _parseDynamicTableSizeUpdate():go.Error return @:_0 __self__.value._parseDynamicTableSizeUpdate();
    @:keep
    public dynamic function _callEmit(_hf:_internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField):go.Error return @:_0 __self__.value._callEmit(_hf);
    @:keep
    public dynamic function _parseFieldLiteral(_n:go.GoUInt8, _it:_internal.golangdotorg.x.net.http2.hpack.Hpack_t_indextype.T_indexType):go.Error return @:_0 __self__.value._parseFieldLiteral(_n, _it);
    @:keep
    public dynamic function _parseFieldIndexed():go.Error return @:_0 __self__.value._parseFieldIndexed();
    @:keep
    public dynamic function _parseHeaderFieldRepr():go.Error return @:_0 __self__.value._parseHeaderFieldRepr();
    @:keep
    public dynamic function write(_p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.write(_p);
    @:keep
    public dynamic function close():go.Error return @:_0 __self__.value.close();
    @:keep
    public dynamic function decodeFull(_p:go.Slice<go.GoUInt8>):{ var _0 : go.Slice<_internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField>; var _1 : go.Error; } return @:_0 __self__.value.decodeFull(_p);
    @:keep
    public dynamic function _at(_i:go.GoUInt64):{ var _0 : _internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField; var _1 : Bool; } return @:_0 __self__.value._at(_i);
    @:keep
    public dynamic function _maxTableIndex():go.GoInt return @:_0 __self__.value._maxTableIndex();
    @:keep
    public dynamic function setAllowedMaxDynamicTableSize(_v:go.GoUInt32):Void @:_0 __self__.value.setAllowedMaxDynamicTableSize(_v);
    @:keep
    public dynamic function setMaxDynamicTableSize(_v:go.GoUInt32):Void @:_0 __self__.value.setMaxDynamicTableSize(_v);
    @:keep
    public dynamic function emitEnabled():Bool return @:_0 __self__.value.emitEnabled();
    @:keep
    public dynamic function setEmitEnabled(_v:Bool):Void @:_0 __self__.value.setEmitEnabled(_v);
    @:keep
    public dynamic function setEmitFunc(_emitFunc:_internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField -> Void):Void @:_0 __self__.value.setEmitFunc(_emitFunc);
    @:keep
    public dynamic function setMaxStringLength(_n:go.GoInt):Void @:_0 __self__.value.setMaxStringLength(_n);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : _internal.golangdotorg.x.net.http2.hpack.Hpack_decoderpointer.DecoderPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
