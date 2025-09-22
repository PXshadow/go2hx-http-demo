package _internal.golangdotorg.x.text.unicode.norm;
import _internal.golangdotorg.x.text.transform.Transform;
import go._internal.unicode.utf8.Utf8;
import go._internal.encoding.binary.Binary;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
class Form_asInterface {
    @:keep
    public dynamic function _transform(_dst:go.Slice<go.GoUInt8>, _src:go.Slice<go.GoUInt8>, _atEOF:Bool):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.Error; } return @:_0 __self__.value._transform(_dst, _src, _atEOF);
    @:keep
    public dynamic function transform(_dst:go.Slice<go.GoUInt8>, _src:go.Slice<go.GoUInt8>, _atEOF:Bool):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.Error; } return @:_0 __self__.value.transform(_dst, _src, _atEOF);
    @:keep
    public dynamic function reset():Void @:_0 __self__.value.reset();
    @:keep
    public dynamic function reader(_r:go._internal.io.Io_reader.Reader):go._internal.io.Io_reader.Reader return @:_0 __self__.value.reader(_r);
    @:keep
    public dynamic function writer(_w:go._internal.io.Io_writer.Writer):go._internal.io.Io_writecloser.WriteCloser return @:_0 __self__.value.writer(_w);
    @:keep
    public dynamic function lastBoundary(_b:go.Slice<go.GoUInt8>):go.GoInt return @:_0 __self__.value.lastBoundary(_b);
    @:keep
    public dynamic function _nextBoundary(_src:_internal.golangdotorg.x.text.unicode.norm.Norm_t_input.T_input, _nsrc:go.GoInt, _atEOF:Bool):go.GoInt return @:_0 __self__.value._nextBoundary(_src, _nsrc, _atEOF);
    @:keep
    public dynamic function nextBoundaryInString(_s:go.GoString, _atEOF:Bool):go.GoInt return @:_0 __self__.value.nextBoundaryInString(_s, _atEOF);
    @:keep
    public dynamic function nextBoundary(_b:go.Slice<go.GoUInt8>, _atEOF:Bool):go.GoInt return @:_0 __self__.value.nextBoundary(_b, _atEOF);
    @:keep
    public dynamic function firstBoundaryInString(_s:go.GoString):go.GoInt return @:_0 __self__.value.firstBoundaryInString(_s);
    @:keep
    public dynamic function _firstBoundary(_src:_internal.golangdotorg.x.text.unicode.norm.Norm_t_input.T_input, _nsrc:go.GoInt):go.GoInt return @:_0 __self__.value._firstBoundary(_src, _nsrc);
    @:keep
    public dynamic function firstBoundary(_b:go.Slice<go.GoUInt8>):go.GoInt return @:_0 __self__.value.firstBoundary(_b);
    @:keep
    public dynamic function quickSpanString(_s:go.GoString):go.GoInt return @:_0 __self__.value.quickSpanString(_s);
    @:keep
    public dynamic function spanString(_s:go.GoString, _atEOF:Bool):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.spanString(_s, _atEOF);
    @:keep
    public dynamic function span(_b:go.Slice<go.GoUInt8>, _atEOF:Bool):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.span(_b, _atEOF);
    @:keep
    public dynamic function quickSpan(_b:go.Slice<go.GoUInt8>):go.GoInt return @:_0 __self__.value.quickSpan(_b);
    @:keep
    public dynamic function appendString(_out:go.Slice<go.GoUInt8>, _src:go.GoString):go.Slice<go.GoUInt8> return @:_0 __self__.value.appendString(_out, _src);
    @:keep
    public dynamic function _doAppend(_out:go.Slice<go.GoUInt8>, _src:_internal.golangdotorg.x.text.unicode.norm.Norm_t_input.T_input, _n:go.GoInt):go.Slice<go.GoUInt8> return @:_0 __self__.value._doAppend(_out, _src, _n);
    @:keep
    public dynamic function append(_out:go.Slice<go.GoUInt8>, _src:haxe.Rest<go.GoUInt8>):go.Slice<go.GoUInt8> return @:_0 __self__.value.append(_out, ..._src);
    @:keep
    public dynamic function isNormalString(_s:go.GoString):Bool return @:_0 __self__.value.isNormalString(_s);
    @:keep
    public dynamic function isNormal(_b:go.Slice<go.GoUInt8>):Bool return @:_0 __self__.value.isNormal(_b);
    @:keep
    public dynamic function string(_s:go.GoString):go.GoString return @:_0 __self__.value.string(_s);
    @:keep
    public dynamic function bytes(_b:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> return @:_0 __self__.value.bytes(_b);
    @:keep
    public dynamic function propertiesString(_s:go.GoString):_internal.golangdotorg.x.text.unicode.norm.Norm_properties.Properties return @:_0 __self__.value.propertiesString(_s);
    @:keep
    public dynamic function properties(_s:go.Slice<go.GoUInt8>):_internal.golangdotorg.x.text.unicode.norm.Norm_properties.Properties return @:_0 __self__.value.properties(_s);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : _internal.golangdotorg.x.text.unicode.norm.Norm_formpointer.FormPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
