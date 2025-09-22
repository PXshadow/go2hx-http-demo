package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
function splitAfterN(_s:go.GoString, _sep:go.GoString, _n:go.GoInt):go.Slice<go.GoString> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L297"
        return go._internal.strings.Strings__gensplit._genSplit(_s?.__copy__(), _sep?.__copy__(), (_sep.length), _n);
    }
