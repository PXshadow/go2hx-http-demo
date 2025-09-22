package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
class Builder_asInterface {
    @:keep
    public dynamic function writeString(_s:go.GoString):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.writeString(_s);
    @:keep
    public dynamic function writeRune(_r:go.GoInt32):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.writeRune(_r);
    @:keep
    public dynamic function writeByte(_c:go.GoUInt8):go.Error return @:_0 __self__.value.writeByte(_c);
    @:keep
    public dynamic function write(_p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.write(_p);
    @:keep
    public dynamic function grow(_n:go.GoInt):Void @:_0 __self__.value.grow(_n);
    @:keep
    public dynamic function _grow(_n:go.GoInt):Void @:_0 __self__.value._grow(_n);
    @:keep
    public dynamic function reset():Void @:_0 __self__.value.reset();
    @:keep
    public dynamic function cap():go.GoInt return @:_0 __self__.value.cap();
    @:keep
    public dynamic function len():go.GoInt return @:_0 __self__.value.len();
    @:keep
    public dynamic function string():go.GoString return @:_0 __self__.value.string();
    @:keep
    public dynamic function _copyCheck():Void @:_0 __self__.value._copyCheck();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.strings.Strings_builderpointer.BuilderPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
