package go._internal.path.filepath;
import go._internal.errors.Errors;
import go._internal.io.fs.Fs;
import go._internal.os.Os;
import go._internal.strings.Strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
@:structInit @:using(go._internal.path.filepath.Filepath_t_statdirentry_static_extension.T_statDirEntry_static_extension) @:using(go._internal.path.filepath.Filepath_t_statdirentry_static_extension.T_statDirEntry_static_extension) class T_statDirEntry {
    public var _info : go._internal.io.fs.Fs_fileinfo.FileInfo = (null : go._internal.io.fs.Fs_fileinfo.FileInfo);
    public function new(?_info:go._internal.io.fs.Fs_fileinfo.FileInfo) {
        if (_info != null) this._info = _info;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_info", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotfsdotfs_fileinfodotfileinfo.__type__godot_internaldotiodotfsdotFs_fileinfodotFileInfo }, optional : false }])));
    public function __copy__() {
        return new T_statDirEntry(_info);
    }
}
