package go._internal.io.fs;
import go._internal.errors.Errors;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.oserror.Oserror;
import go._internal.path.Path;
import go._internal.sort.Sort;
import go._internal.io.Io;
@:structInit @:using(go._internal.io.fs.Fs_t_dirinfo_static_extension.T_dirInfo_static_extension) @:using(go._internal.io.fs.Fs_t_dirinfo_static_extension.T_dirInfo_static_extension) class T_dirInfo {
    public var _fileInfo : go._internal.io.fs.Fs_fileinfo.FileInfo = (null : go._internal.io.fs.Fs_fileinfo.FileInfo);
    public function new(?_fileInfo:go._internal.io.fs.Fs_fileinfo.FileInfo) {
        if (_fileInfo != null) this._fileInfo = _fileInfo;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_fileInfo", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotfsdotfs_fileinfodotfileinfo.__type__godot_internaldotiodotfsdotFs_fileinfodotFileInfo }, optional : false }])));
    public function __copy__() {
        return new T_dirInfo(_fileInfo);
    }
}
