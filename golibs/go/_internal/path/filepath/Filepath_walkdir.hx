package go._internal.path.filepath;
import go._internal.errors.Errors;
import go._internal.io.fs.Fs;
import go._internal.os.Os;
import go._internal.strings.Strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
function walkDir(_root:go.GoString, _fn:go._internal.io.fs.Fs_walkdirfunc.WalkDirFunc):go.Error {
        var __tmp__ = go._internal.os.Os_lstat.lstat(_root?.__copy__()), _info:go._internal.io.fs.Fs_fileinfo.FileInfo = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L544"
        if (_err != null) {
            _err = _fn(_root?.__copy__(), (null : go._internal.io.fs.Fs_direntry.DirEntry), _err);
        } else {
            _err = go._internal.path.filepath.Filepath__walkdir._walkDir(_root?.__copy__(), go.Go.asInterface((go.Go.setRef((new go._internal.path.filepath.Filepath_t_statdirentry.T_statDirEntry(_info) : go._internal.path.filepath.Filepath_t_statdirentry.T_statDirEntry), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotpathdotfilepathdotfilepath_t_statdirentrydott_statdirentry.__type__godot_internaldotpathdotfilepathdotFilepath_t_statdirentrydotT_statDirEntry })) : go.Ref<go._internal.path.filepath.Filepath_t_statdirentry.T_statDirEntry>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotpathdotfilepathdotfilepath_t_statdirentrydott_statdirentry.__type__godot_internaldotpathdotfilepathdotFilepath_t_statdirentrydotT_statDirEntry })), _fn);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L549"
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
        })) || (({
            final __t__ = _err;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        }) == ({
            final __t__ = go._internal.path.filepath.Filepath_skipall.skipAll;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        })) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L550"
            return (null : go.Error);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/path.go#L552"
        return _err;
    }
