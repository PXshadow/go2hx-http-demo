package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
@:keep class T_replacer_static_extension {
    @:interfacetypeffun
    static public function writeString(t:go._internal.strings.Strings_t_replacer.T_replacer, _w:go._internal.io.Io_writer.Writer, _s:go.GoString):{ var _0 : go.GoInt; var _1 : go.Error; } return t.writeString(_w, _s);
    @:interfacetypeffun
    static public function replace(t:go._internal.strings.Strings_t_replacer.T_replacer, _s:go.GoString):go.GoString return t.replace(_s);
}
