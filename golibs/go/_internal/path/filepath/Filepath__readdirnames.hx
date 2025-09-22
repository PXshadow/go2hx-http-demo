package go._internal.path.filepath;
import go._internal.errors.Errors;
import go._internal.io.fs.Fs;
import go._internal.os.Os;
import go._internal.strings.Strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
function _readDirNames(_dirname:go.GoString):{ var _0 : go.Slice<go.GoString>; var _1 : go.Error; } {
        var __tmp__ = go._internal.os.Os_open.open(_dirname?.__copy__()), _f:go.Ref<go._internal.os.Os_file.File> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L615"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L616"
            return { _0 : (null : go.Slice<go.GoString>), _1 : _err };
        };
        var __tmp__ = _f.readdirnames((-1 : go.GoInt)), _names:go.Slice<go.GoString> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L619"
        _f.close();
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L620"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L621"
            return { _0 : (null : go.Slice<go.GoString>), _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L623"
        go._internal.sort.Sort_strings.strings(_names);
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L624"
        return { _0 : _names, _1 : (null : go.Error) };
    }
