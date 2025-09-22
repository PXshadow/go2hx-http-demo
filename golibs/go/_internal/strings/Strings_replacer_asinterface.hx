package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
class Replacer_asInterface {
    @:keep
    public dynamic function writeString(_w:go._internal.io.Io_writer.Writer, _s:go.GoString):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.writeString(_w, _s);
    @:keep
    public dynamic function replace(_s:go.GoString):go.GoString return @:_0 __self__.value.replace(_s);
    @:keep
    public dynamic function _build():go._internal.strings.Strings_t_replacer.T_replacer return @:_0 __self__.value._build();
    @:keep
    public dynamic function _buildOnce():Void @:_0 __self__.value._buildOnce();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.strings.Strings_replacerpointer.ReplacerPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
