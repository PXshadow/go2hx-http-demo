package go._internal.io.fs;
import go._internal.errors.Errors;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.oserror.Oserror;
import go._internal.path.Path;
import go._internal.sort.Sort;
import go._internal.io.Io;
function fileInfoToDirEntry(_info:go._internal.io.fs.Fs_fileinfo.FileInfo):go._internal.io.fs.Fs_direntry.DirEntry {
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/readdir.go#L77"
        if (_info == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/readdir.go#L78"
            return (null : go._internal.io.fs.Fs_direntry.DirEntry);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/readdir.go#L80"
        return go.Go.asInterface(({ _fileInfo : _info } : go._internal.io.fs.Fs_t_dirinfo.T_dirInfo), _internal.gotype.Gotype___type__godot_internaldotiodotfsdotfs_t_dirinfodott_dirinfo.__type__godot_internaldotiodotfsdotFs_t_dirinfodotT_dirInfo);
    }
