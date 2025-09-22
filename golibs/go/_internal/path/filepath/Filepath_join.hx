package go._internal.path.filepath;
import go._internal.errors.Errors;
import go._internal.io.fs.Fs;
import go._internal.os.Os;
import go._internal.strings.Strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
function join(_elem:haxe.Rest<go.GoString>):go.GoString {
        var _elem = new go.Slice<go.GoString>(_elem.length, 0, ..._elem);
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L278"
        return go._internal.path.filepath.Filepath__join._join(_elem)?.__copy__();
    }
