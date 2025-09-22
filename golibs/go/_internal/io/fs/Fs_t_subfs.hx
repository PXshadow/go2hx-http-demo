package go._internal.io.fs;
import go._internal.errors.Errors;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.oserror.Oserror;
import go._internal.path.Path;
import go._internal.sort.Sort;
import go._internal.io.Io;
@:structInit @:using(go._internal.io.fs.Fs_t_subfs_static_extension.T_subFS_static_extension) @:using(go._internal.io.fs.Fs_t_subfs_static_extension.T_subFS_static_extension) class T_subFS {
    public var _fsys : go._internal.io.fs.Fs_fs.FS = (null : go._internal.io.fs.Fs_fs.FS);
    public var _dir : go.GoString = "";
    public function new(?_fsys:go._internal.io.fs.Fs_fs.FS, ?_dir:go.GoString) {
        if (_fsys != null) this._fsys = _fsys;
        if (_dir != null) this._dir = _dir;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_fsys", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotfsdotfs_fsdotfs.__type__godot_internaldotiodotfsdotFs_fsdotFS }, optional : false }, { name : "_dir", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }])));
    public function __copy__() {
        return new T_subFS(_fsys, _dir);
    }
}
