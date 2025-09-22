package go._internal.path.filepath;
import go._internal.errors.Errors;
import go._internal.io.fs.Fs;
import go._internal.os.Os;
import go._internal.strings.Strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
function _walk(_path:go.GoString, _info:go._internal.io.fs.Fs_fileinfo.FileInfo, _walkFn:go._internal.path.filepath.Filepath_walkfunc.WalkFunc):go.Error {
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L491"
        if (!_info.isDir()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L492"
            return _walkFn(_path?.__copy__(), _info, (null : go.Error));
        };
        var __tmp__ = go._internal.path.filepath.Filepath__readdirnames._readDirNames(_path?.__copy__()), _names:go.Slice<go.GoString> = __tmp__._0, _err:go.Error = __tmp__._1;
        var _err1 = (_walkFn(_path?.__copy__(), _info, _err) : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L500"
        if (((_err != null) || (_err1 != null) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L505"
            return _err1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L508"
        if (_names != null) for (__0 => _name in _names) {
            var _filename = (go._internal.path.filepath.Filepath_join.join(_path?.__copy__(), _name?.__copy__())?.__copy__() : go.GoString);
            var __tmp__ = go._internal.path.filepath.Filepath__lstat._lstat(_filename?.__copy__()), _fileInfo:go._internal.io.fs.Fs_fileinfo.FileInfo = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L511"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L512"
                {
                    var _err = (_walkFn(_filename?.__copy__(), _fileInfo, _err) : go.Error);
                    if (((_err != null) && (({
                        final __t__ = _err;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }) != ({
                        final __t__ = go._internal.path.filepath.Filepath_skipdir.skipDir;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    })) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L513"
                        return _err;
                    };
                };
            } else {
                _err = go._internal.path.filepath.Filepath__walk._walk(_filename?.__copy__(), _fileInfo, _walkFn);
                //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L517"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L518"
                    if ((!_fileInfo.isDir() || (({
                        final __t__ = _err;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }) != ({
                        final __t__ = go._internal.path.filepath.Filepath_skipdir.skipDir;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    })) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L519"
                        return _err;
                    };
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L524"
        return (null : go.Error);
    }
