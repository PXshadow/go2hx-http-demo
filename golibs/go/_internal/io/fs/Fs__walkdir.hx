package go._internal.io.fs;
import go._internal.errors.Errors;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.oserror.Oserror;
import go._internal.path.Path;
import go._internal.sort.Sort;
import go._internal.io.Io;
function _walkDir(_fsys:go._internal.io.fs.Fs_fs.FS, _name:go.GoString, _d:go._internal.io.fs.Fs_direntry.DirEntry, _walkDirFn:go._internal.io.fs.Fs_walkdirfunc.WalkDirFunc):go.Error {
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/walk.go#L73"
        {
            var _err = (_walkDirFn(_name?.__copy__(), _d, (null : go.Error)) : go.Error);
            if (((_err != null) || !_d.isDir() : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/walk.go#L74"
                if (((({
                    final __t__ = _err;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }) == ({
                    final __t__ = go._internal.io.fs.Fs_skipdir.skipDir;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                })) && _d.isDir() : Bool)) {
                    _err = (null : go.Error);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/walk.go#L78"
                return _err;
            };
        };
        var __tmp__ = go._internal.io.fs.Fs_readdir.readDir(_fsys, _name?.__copy__()), _dirs:go.Slice<go._internal.io.fs.Fs_direntry.DirEntry> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/walk.go#L82"
        if (_err != null) {
            _err = _walkDirFn(_name?.__copy__(), _d, _err);
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/walk.go#L85"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/walk.go#L86"
                if (((({
                    final __t__ = _err;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }) == ({
                    final __t__ = go._internal.io.fs.Fs_skipdir.skipDir;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                })) && _d.isDir() : Bool)) {
                    _err = (null : go.Error);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/walk.go#L89"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/walk.go#L93"
        if (_dirs != null) for (__0 => _d1 in _dirs) {
            var _name1 = (go._internal.path.Path_join.join(_name?.__copy__(), _d1.name()?.__copy__())?.__copy__() : go.GoString);
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/walk.go#L95"
            {
                var _err = (go._internal.io.fs.Fs__walkdir._walkDir(_fsys, _name1?.__copy__(), _d1, _walkDirFn) : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/walk.go#L96"
                    if (({
                        final __t__ = _err;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }) == (({
                        final __t__ = go._internal.io.fs.Fs_skipdir.skipDir;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/walk.go#L97"
                        break;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/walk.go#L99"
                    return _err;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/walk.go#L102"
        return (null : go.Error);
    }
