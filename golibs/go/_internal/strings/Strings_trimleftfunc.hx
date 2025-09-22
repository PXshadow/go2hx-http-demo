package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
function trimLeftFunc(_s:go.GoString, _f:go.GoInt32 -> Bool):go.GoString {
        var _i = (go._internal.strings.Strings__indexfunc._indexFunc(_s?.__copy__(), _f, false) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L803"
        if (_i == ((-1 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L804"
            return (go.Go.str() : go.GoString)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L806"
        return (_s.__slice__(_i) : go.GoString)?.__copy__();
    }
