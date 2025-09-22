package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
function newReader(_s:go.GoString):go.Ref<go._internal.strings.Strings_reader.Reader> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/reader.go#L160"
        return (go.Go.setRef((new go._internal.strings.Strings_reader.Reader(_s?.__copy__(), (0i64 : go.GoInt64), (-1 : go.GoInt)) : go._internal.strings.Strings_reader.Reader), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstringsdotstrings_readerdotreader.__type__godot_internaldotstringsdotStrings_readerdotReader })) : go.Ref<go._internal.strings.Strings_reader.Reader>);
    }
