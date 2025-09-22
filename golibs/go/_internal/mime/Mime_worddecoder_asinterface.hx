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
class WordDecoder_asInterface {
    @:keep
    public dynamic function _convert(_buf:go.Ref<go._internal.strings.Strings_builder.Builder>, _charset:go.GoString, _content:go.Slice<go.GoUInt8>):go.Error return @:_0 __self__.value._convert(_buf, _charset, _content);
    @:keep
    public dynamic function decodeHeader(_header:go.GoString):{ var _0 : go.GoString; var _1 : go.Error; } return @:_0 __self__.value.decodeHeader(_header);
    @:keep
    public dynamic function decode(_word:go.GoString):{ var _0 : go.GoString; var _1 : go.Error; } return @:_0 __self__.value.decode(_word);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.mime.Mime_worddecoderpointer.WordDecoderPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
