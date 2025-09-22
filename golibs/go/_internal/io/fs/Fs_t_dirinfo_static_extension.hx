package go._internal.io.fs;
import go._internal.errors.Errors;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.oserror.Oserror;
import go._internal.path.Path;
import go._internal.sort.Sort;
import go._internal.io.Io;
@:keep @:allow(go._internal.io.fs.Fs.T_dirInfo_asInterface) class T_dirInfo_static_extension {
    @:keep
    @:tdfield
    static public function string( _di:go._internal.io.fs.Fs_t_dirinfo.T_dirInfo):go.GoString {
        @:recv var _di:go._internal.io.fs.Fs_t_dirinfo.T_dirInfo = _di?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/readdir.go#L71"
        return go._internal.io.fs.Fs_formatdirentry.formatDirEntry(go.Go.asInterface(_di, _internal.gotype.Gotype___type__godot_internaldotiodotfsdotfs_t_dirinfodott_dirinfo.__type__godot_internaldotiodotfsdotFs_t_dirinfodotT_dirInfo))?.__copy__();
    }
    @:keep
    @:tdfield
    static public function name( _di:go._internal.io.fs.Fs_t_dirinfo.T_dirInfo):go.GoString {
        @:recv var _di:go._internal.io.fs.Fs_t_dirinfo.T_dirInfo = _di?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/readdir.go#L67"
        return _di._fileInfo.name()?.__copy__();
    }
    @:keep
    @:tdfield
    static public function info( _di:go._internal.io.fs.Fs_t_dirinfo.T_dirInfo):{ var _0 : go._internal.io.fs.Fs_fileinfo.FileInfo; var _1 : go.Error; } {
        @:recv var _di:go._internal.io.fs.Fs_t_dirinfo.T_dirInfo = _di?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/readdir.go#L63"
        return { _0 : _di._fileInfo, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function type( _di:go._internal.io.fs.Fs_t_dirinfo.T_dirInfo):go._internal.io.fs.Fs_filemode.FileMode {
        @:recv var _di:go._internal.io.fs.Fs_t_dirinfo.T_dirInfo = _di?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/readdir.go#L59"
        return _di._fileInfo.mode().type();
    }
    @:keep
    @:tdfield
    static public function isDir( _di:go._internal.io.fs.Fs_t_dirinfo.T_dirInfo):Bool {
        @:recv var _di:go._internal.io.fs.Fs_t_dirinfo.T_dirInfo = _di?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/readdir.go#L55"
        return _di._fileInfo.isDir();
    }
}
