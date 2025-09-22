package go._internal.io.fs;
import go._internal.errors.Errors;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.oserror.Oserror;
import go._internal.path.Path;
import go._internal.sort.Sort;
import go._internal.io.Io;
function sub(_fsys:go._internal.io.fs.Fs_fs.FS, _dir:go.GoString):{ var _0 : go._internal.io.fs.Fs_fs.FS; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/sub.go#L35"
        if (!go._internal.io.fs.Fs_validpath.validPath(_dir?.__copy__())) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/sub.go#L36"
            return { _0 : (null : go._internal.io.fs.Fs_fs.FS), _1 : go.Go.asInterface((go.Go.setRef(({ op : ("sub" : go.GoString), path : _dir?.__copy__(), err : go._internal.errors.Errors_new_.new_(("invalid name" : go.GoString)) } : go._internal.io.fs.Fs_patherror.PathError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotfsdotfs_patherrordotpatherror.__type__godot_internaldotiodotfsdotFs_patherrordotPathError })) : go.Ref<go._internal.io.fs.Fs_patherror.PathError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotfsdotfs_patherrordotpatherror.__type__godot_internaldotiodotfsdotFs_patherrordotPathError })) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/sub.go#L38"
        if (_dir == (("." : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/sub.go#L39"
            return { _0 : _fsys, _1 : (null : go.Error) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/sub.go#L41"
        {
            var __tmp__ = @:castTranslate try {
                { _0 : (go.Go.typeAssert(({
                    final __t__ = _fsys;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotfsdotfs_fsdotfs.__type__godot_internaldotiodotfsdotFs_fsdotFS)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), _internal.gotype.Gotype___type__godot_internaldotiodotfsdotfs_subfsdotsubfs.__type__godot_internaldotiodotfsdotFs_subfsdotSubFS) : go._internal.io.fs.Fs_subfs.SubFS), _1 : true };
            } catch(__exception__) {
                { _0 : (null : go._internal.io.fs.Fs_subfs.SubFS), _1 : false };
            }, _fsys = __tmp__._0, _ok = __tmp__._1;
            if (_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/sub.go#L42"
                return _fsys.sub(_dir?.__copy__());
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/sub.go#L44"
        return { _0 : go.Go.asInterface((go.Go.setRef((new go._internal.io.fs.Fs_t_subfs.T_subFS(_fsys, _dir?.__copy__()) : go._internal.io.fs.Fs_t_subfs.T_subFS), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotfsdotfs_t_subfsdott_subfs.__type__godot_internaldotiodotfsdotFs_t_subfsdotT_subFS })) : go.Ref<go._internal.io.fs.Fs_t_subfs.T_subFS>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotfsdotfs_t_subfsdott_subfs.__type__godot_internaldotiodotfsdotFs_t_subfsdotT_subFS })), _1 : (null : go.Error) };
    }
