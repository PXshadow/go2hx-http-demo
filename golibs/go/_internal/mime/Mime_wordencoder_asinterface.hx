package go._internal.mime;
import go._internal.errors.Errors;
import go._internal.encoding.base64.Base64;
import go._internal.strings.Strings;
import go._internal.fmt.Fmt;
import go._internal.sort.Sort;
import go._internal.unicode.Unicode;
import go._internal.os.Os;
import go._internal.bufio.Bufio;
import go._internal.bytes.Bytes;
import go._internal.io.Io;
import go._internal.unicode.utf8.Utf8;
class WordEncoder_asInterface {
    @:keep
    public dynamic function _splitWord(_buf:go.Ref<go._internal.strings.Strings_builder.Builder>, _charset:go.GoString):Void @:_0 __self__.value._splitWord(_buf, _charset);
    @:keep
    public dynamic function _openWord(_buf:go.Ref<go._internal.strings.Strings_builder.Builder>, _charset:go.GoString):Void @:_0 __self__.value._openWord(_buf, _charset);
    @:keep
    public dynamic function _qEncode(_buf:go.Ref<go._internal.strings.Strings_builder.Builder>, _charset:go.GoString, _s:go.GoString):Void @:_0 __self__.value._qEncode(_buf, _charset, _s);
    @:keep
    public dynamic function _bEncode(_buf:go.Ref<go._internal.strings.Strings_builder.Builder>, _charset:go.GoString, _s:go.GoString):Void @:_0 __self__.value._bEncode(_buf, _charset, _s);
    @:keep
    public dynamic function _encodeWord(_charset:go.GoString, _s:go.GoString):go.GoString return @:_0 __self__.value._encodeWord(_charset, _s);
    @:keep
    public dynamic function encode(_charset:go.GoString, _s:go.GoString):go.GoString return @:_0 __self__.value.encode(_charset, _s);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.mime.Mime_wordencoderpointer.WordEncoderPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
