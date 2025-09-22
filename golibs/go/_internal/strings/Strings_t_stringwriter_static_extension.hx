package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
@:keep @:allow(go._internal.strings.Strings.T_stringWriter_asInterface) class T_stringWriter_static_extension {
    @:keep
    @:tdfield
    static public function writeString( _w:go._internal.strings.Strings_t_stringwriter.T_stringWriter, _s:go.GoString):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _w:go._internal.strings.Strings_t_stringwriter.T_stringWriter = _w?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L319"
        return _w._w.write((_s : go.Slice<go.GoUInt8>));
    }
}
