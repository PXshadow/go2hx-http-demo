package go._internal.path;
import go._internal.errors.Errors;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.utf8.Utf8;
function dir(_path:go.GoString):go.GoString {
        var __tmp__ = go._internal.path.Path_split.split(_path?.__copy__()), _dir:go.GoString = __tmp__._0, __0:go.GoString = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/path.go#L232"
        return go._internal.path.Path_clean.clean(_dir?.__copy__())?.__copy__();
    }
