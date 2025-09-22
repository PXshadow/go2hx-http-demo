package go._internal.encoding.base64;
import go._internal.encoding.binary.Binary;
import go._internal.io.Io;
import go._internal.strconv.Strconv;
@:keep @:allow(go._internal.encoding.base64.Base64.CorruptInputError_asInterface) class CorruptInputError_static_extension {
    @:keep
    @:tdfield
    static public function error( _e:go._internal.encoding.base64.Base64_corruptinputerror.CorruptInputError):go.GoString {
        @:recv var _e:go._internal.encoding.base64.Base64_corruptinputerror.CorruptInputError = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/base64/base64.go#L293"
        return (("illegal base64 data at input byte " : go.GoString) + go._internal.strconv.Strconv_formatint.formatInt((_e : go.GoInt64), (10 : go.GoInt))?.__copy__() : go.GoString)?.__copy__();
    }
}
