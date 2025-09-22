package go._internal.path.filepath;
import go._internal.errors.Errors;
import go._internal.io.fs.Fs;
import go._internal.os.Os;
import go._internal.strings.Strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
function _walkDir(_path:go.GoString, _d:go._internal.io.fs.Fs_direntry.DirEntry, _walkDirFn:go._internal.io.fs.Fs_walkdirfunc.WalkDirFunc):go.Error {
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L457"
        {
            var _err = (_walkDirFn(_path?.__copy__(), _d, (null : go.Error)) : go.Error);
            if (((_err != null) || !_d.isDir() : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L458"
                if (((({
                    final __t__ = _err;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }) == ({
                    final __t__ = go._internal.path.filepath.Filepath_skipdir.skipDir;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                })) && _d.isDir() : Bool)) {
                    _err = (null : go.Error);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L462"
                return _err;
            };
        };
        var __tmp__ = go._internal.path.filepath.Filepath__readdir._readDir(_path?.__copy__()), _dirs:go.Slice<go._internal.io.fs.Fs_direntry.DirEntry> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L466"
        if (_err != null) {
            _err = _walkDirFn(_path?.__copy__(), _d, _err);
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L469"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L470"
                if (((({
                    final __t__ = _err;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }) == ({
                    final __t__ = go._internal.path.filepath.Filepath_skipdir.skipDir;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                })) && _d.isDir() : Bool)) {
                    _err = (null : go.Error);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L473"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L477"
        if (_dirs != null) for (__0 => _d1 in _dirs) {
            var _path1 = (go._internal.path.filepath.Filepath_join.join(_path?.__copy__(), _d1.name()?.__copy__())?.__copy__() : go.GoString);
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L479"
            {
                var _err = (go._internal.path.filepath.Filepath__walkdir._walkDir(_path1?.__copy__(), _d1, _walkDirFn) : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L480"
                    if (({
                        final __t__ = _err;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }) == (({
                        final __t__ = go._internal.path.filepath.Filepath_skipdir.skipDir;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L481"
                        break;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L483"
                    return _err;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L486"
        return (null : go.Error);
    }
