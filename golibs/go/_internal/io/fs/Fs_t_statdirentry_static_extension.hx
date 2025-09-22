package go._internal.io.fs;
import go._internal.errors.Errors;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.oserror.Oserror;
import go._internal.path.Path;
import go._internal.sort.Sort;
import go._internal.io.Io;
@:keep @:allow(go._internal.io.fs.Fs.T_statDirEntry_asInterface) class T_statDirEntry_static_extension {
    @:keep
    @:tdfield
    static public function string( _d:go.Ref<go._internal.io.fs.Fs_t_statdirentry.T_statDirEntry>):go.GoString {
        @:recv var _d:go.Ref<go._internal.io.fs.Fs_t_statdirentry.T_statDirEntry> = _d;
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/walk.go#L140"
        return go._internal.io.fs.Fs_formatdirentry.formatDirEntry(go.Go.asInterface(_d, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotfsdotfs_t_statdirentrydott_statdirentry.__type__godot_internaldotiodotfsdotFs_t_statdirentrydotT_statDirEntry })))?.__copy__();
    }
    @:keep
    @:tdfield
    static public function info( _d:go.Ref<go._internal.io.fs.Fs_t_statdirentry.T_statDirEntry>):{ var _0 : go._internal.io.fs.Fs_fileinfo.FileInfo; var _1 : go.Error; } {
        @:recv var _d:go.Ref<go._internal.io.fs.Fs_t_statdirentry.T_statDirEntry> = _d;
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/walk.go#L137"
        return { _0 : (@:checkr _d ?? throw "null pointer dereference")._info, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function type( _d:go.Ref<go._internal.io.fs.Fs_t_statdirentry.T_statDirEntry>):go._internal.io.fs.Fs_filemode.FileMode {
        @:recv var _d:go.Ref<go._internal.io.fs.Fs_t_statdirentry.T_statDirEntry> = _d;
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/walk.go#L136"
        return (@:checkr _d ?? throw "null pointer dereference")._info.mode().type();
    }
    @:keep
    @:tdfield
    static public function isDir( _d:go.Ref<go._internal.io.fs.Fs_t_statdirentry.T_statDirEntry>):Bool {
        @:recv var _d:go.Ref<go._internal.io.fs.Fs_t_statdirentry.T_statDirEntry> = _d;
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/walk.go#L135"
        return (@:checkr _d ?? throw "null pointer dereference")._info.isDir();
    }
    @:keep
    @:tdfield
    static public function name( _d:go.Ref<go._internal.io.fs.Fs_t_statdirentry.T_statDirEntry>):go.GoString {
        @:recv var _d:go.Ref<go._internal.io.fs.Fs_t_statdirentry.T_statDirEntry> = _d;
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/walk.go#L134"
        return (@:checkr _d ?? throw "null pointer dereference")._info.name()?.__copy__();
    }
}
