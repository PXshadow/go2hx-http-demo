package go.io.fs;
/**
    * The single letters are the abbreviations
    * used by the String method's formatting.
    
    * d: is a directory
**/
var modeDir : FileMode = 2147483648i64;
/**
    * The defined file mode bits are the most significant bits of the FileMode.
    * The nine least-significant bits are the standard Unix rwxrwxrwx permissions.
    * The values of these bits should be considered part of the public API and
    * may be used in wire protocols or disk representations: they must not be
    * changed, although new bits might be added.
    
    * a: append-only
**/
var modeAppend : FileMode = 1073741824i64;
/**
    * The defined file mode bits are the most significant bits of the FileMode.
    * The nine least-significant bits are the standard Unix rwxrwxrwx permissions.
    * The values of these bits should be considered part of the public API and
    * may be used in wire protocols or disk representations: they must not be
    * changed, although new bits might be added.
    
    * l: exclusive use
**/
var modeExclusive : FileMode = 536870912i64;
/**
    * The defined file mode bits are the most significant bits of the FileMode.
    * The nine least-significant bits are the standard Unix rwxrwxrwx permissions.
    * The values of these bits should be considered part of the public API and
    * may be used in wire protocols or disk representations: they must not be
    * changed, although new bits might be added.
    
    * T: temporary file; Plan 9 only
**/
var modeTemporary : FileMode = 268435456i64;
/**
    * The defined file mode bits are the most significant bits of the FileMode.
    * The nine least-significant bits are the standard Unix rwxrwxrwx permissions.
    * The values of these bits should be considered part of the public API and
    * may be used in wire protocols or disk representations: they must not be
    * changed, although new bits might be added.
    
    * L: symbolic link
**/
var modeSymlink : FileMode = 134217728i64;
/**
    * The defined file mode bits are the most significant bits of the FileMode.
    * The nine least-significant bits are the standard Unix rwxrwxrwx permissions.
    * The values of these bits should be considered part of the public API and
    * may be used in wire protocols or disk representations: they must not be
    * changed, although new bits might be added.
    
    * D: device file
**/
var modeDevice : FileMode = 67108864i64;
/**
    * The defined file mode bits are the most significant bits of the FileMode.
    * The nine least-significant bits are the standard Unix rwxrwxrwx permissions.
    * The values of these bits should be considered part of the public API and
    * may be used in wire protocols or disk representations: they must not be
    * changed, although new bits might be added.
    
    * p: named pipe (FIFO)
**/
var modeNamedPipe : FileMode = 33554432i64;
/**
    * The defined file mode bits are the most significant bits of the FileMode.
    * The nine least-significant bits are the standard Unix rwxrwxrwx permissions.
    * The values of these bits should be considered part of the public API and
    * may be used in wire protocols or disk representations: they must not be
    * changed, although new bits might be added.
    
    * S: Unix domain socket
**/
var modeSocket : FileMode = 16777216i64;
/**
    * The defined file mode bits are the most significant bits of the FileMode.
    * The nine least-significant bits are the standard Unix rwxrwxrwx permissions.
    * The values of these bits should be considered part of the public API and
    * may be used in wire protocols or disk representations: they must not be
    * changed, although new bits might be added.
    
    * u: setuid
**/
var modeSetuid : FileMode = 8388608i64;
/**
    * The defined file mode bits are the most significant bits of the FileMode.
    * The nine least-significant bits are the standard Unix rwxrwxrwx permissions.
    * The values of these bits should be considered part of the public API and
    * may be used in wire protocols or disk representations: they must not be
    * changed, although new bits might be added.
    
    * g: setgid
**/
var modeSetgid : FileMode = 4194304i64;
/**
    * The defined file mode bits are the most significant bits of the FileMode.
    * The nine least-significant bits are the standard Unix rwxrwxrwx permissions.
    * The values of these bits should be considered part of the public API and
    * may be used in wire protocols or disk representations: they must not be
    * changed, although new bits might be added.
    
    * c: Unix character device, when ModeDevice is set
**/
var modeCharDevice : FileMode = 2097152i64;
/**
    * The defined file mode bits are the most significant bits of the FileMode.
    * The nine least-significant bits are the standard Unix rwxrwxrwx permissions.
    * The values of these bits should be considered part of the public API and
    * may be used in wire protocols or disk representations: they must not be
    * changed, although new bits might be added.
    
    * t: sticky
**/
var modeSticky : FileMode = 1048576i64;
/**
    * The defined file mode bits are the most significant bits of the FileMode.
    * The nine least-significant bits are the standard Unix rwxrwxrwx permissions.
    * The values of these bits should be considered part of the public API and
    * may be used in wire protocols or disk representations: they must not be
    * changed, although new bits might be added.
    
    * ?: non-regular file; nothing else is known about this file
**/
var modeIrregular : FileMode = 524288i64;
/**
    * Mask for the type bits. For regular files, none will be set.
    
    
**/
var modeType : FileMode = 2401763328i64;
/**
    * The defined file mode bits are the most significant bits of the FileMode.
    * The nine least-significant bits are the standard Unix rwxrwxrwx permissions.
    * The values of these bits should be considered part of the public API and
    * may be used in wire protocols or disk representations: they must not be
    * changed, although new bits might be added.
    
    * Unix permission bits
**/
var modePerm : FileMode = 511i64;
/**
    * Generic file system errors.
    * Errors returned by file systems can be tested against these errors
    * using errors.Is.
    
    * "invalid argument"
**/
var errInvalid(get, set) : go.Error;
private function get_errInvalid():go.Error return go._internal.io.fs.Fs_errinvalid.errInvalid;
private function set_errInvalid(v:go.Error):go.Error {
    go._internal.io.fs.Fs_errinvalid.errInvalid = v;
    return v;
}
/**
    * Generic file system errors.
    * Errors returned by file systems can be tested against these errors
    * using errors.Is.
    
    * "permission denied"
**/
var errPermission(get, set) : go.Error;
private function get_errPermission():go.Error return go._internal.io.fs.Fs_errpermission.errPermission;
private function set_errPermission(v:go.Error):go.Error {
    go._internal.io.fs.Fs_errpermission.errPermission = v;
    return v;
}
/**
    * Generic file system errors.
    * Errors returned by file systems can be tested against these errors
    * using errors.Is.
    
    * "file already exists"
**/
var errExist(get, set) : go.Error;
private function get_errExist():go.Error return go._internal.io.fs.Fs_errexist.errExist;
private function set_errExist(v:go.Error):go.Error {
    go._internal.io.fs.Fs_errexist.errExist = v;
    return v;
}
/**
    * Generic file system errors.
    * Errors returned by file systems can be tested against these errors
    * using errors.Is.
    
    * "file does not exist"
**/
var errNotExist(get, set) : go.Error;
private function get_errNotExist():go.Error return go._internal.io.fs.Fs_errnotexist.errNotExist;
private function set_errNotExist(v:go.Error):go.Error {
    go._internal.io.fs.Fs_errnotexist.errNotExist = v;
    return v;
}
/**
    * Generic file system errors.
    * Errors returned by file systems can be tested against these errors
    * using errors.Is.
    
    * "file already closed"
**/
var errClosed(get, set) : go.Error;
private function get_errClosed():go.Error return go._internal.io.fs.Fs_errclosed.errClosed;
private function set_errClosed(v:go.Error):go.Error {
    go._internal.io.fs.Fs_errclosed.errClosed = v;
    return v;
}
/**
    * SkipDir is used as a return value from WalkDirFuncs to indicate that
    * the directory named in the call is to be skipped. It is not returned
    * as an error by any function.
    
    
**/
var skipDir(get, set) : go.Error;
private function get_skipDir():go.Error return go._internal.io.fs.Fs_skipdir.skipDir;
private function set_skipDir(v:go.Error):go.Error {
    go._internal.io.fs.Fs_skipdir.skipDir = v;
    return v;
}
/**
    * SkipAll is used as a return value from WalkDirFuncs to indicate that
    * all remaining files and directories are to be skipped. It is not returned
    * as an error by any function.
    
    
**/
var skipAll(get, set) : go.Error;
private function get_skipAll():go.Error return go._internal.io.fs.Fs_skipall.skipAll;
private function set_skipAll(v:go.Error):go.Error {
    go._internal.io.fs.Fs_skipall.skipAll = v;
    return v;
}
/**
    * An FS provides access to a hierarchical file system.
    * 
    * The FS interface is the minimum implementation required of the file system.
    * A file system may implement additional interfaces,
    * such as ReadFileFS, to provide additional or optimized functionality.
    
    
    * @see https://pkg.go.dev/io/fs/#FS
**/
@:eager typedef FS = go._internal.io.fs.Fs_fs.FS;
/**
    * A File provides access to a single file.
    * The File interface is the minimum implementation required of the file.
    * Directory files should also implement ReadDirFile.
    * A file may implement io.ReaderAt or io.Seeker as optimizations.
    
    
    * @see https://pkg.go.dev/io/fs/#File
**/
@:eager typedef File = go._internal.io.fs.Fs_file.File;
/**
    * A DirEntry is an entry read from a directory
    * (using the ReadDir function or a ReadDirFile's ReadDir method).
    
    
    * @see https://pkg.go.dev/io/fs/#DirEntry
**/
@:eager typedef DirEntry = go._internal.io.fs.Fs_direntry.DirEntry;
/**
    * A ReadDirFile is a directory file whose entries can be read with the ReadDir method.
    * Every directory file should implement this interface.
    * (It is permissible for any file to implement this interface,
    * but if so ReadDir should return an error for non-directories.)
    
    
    * @see https://pkg.go.dev/io/fs/#ReadDirFile
**/
@:eager typedef ReadDirFile = go._internal.io.fs.Fs_readdirfile.ReadDirFile;
/**
    * A FileInfo describes a file and is returned by Stat.
    
    
    * @see https://pkg.go.dev/io/fs/#FileInfo
**/
@:eager typedef FileInfo = go._internal.io.fs.Fs_fileinfo.FileInfo;
/**
    * A GlobFS is a file system with a Glob method.
    
    
    * @see https://pkg.go.dev/io/fs/#GlobFS
**/
@:eager typedef GlobFS = go._internal.io.fs.Fs_globfs.GlobFS;
/**
    * ReadDirFS is the interface implemented by a file system
    * that provides an optimized implementation of ReadDir.
    
    
    * @see https://pkg.go.dev/io/fs/#ReadDirFS
**/
@:eager typedef ReadDirFS = go._internal.io.fs.Fs_readdirfs.ReadDirFS;
/**
    * ReadFileFS is the interface implemented by a file system
    * that provides an optimized implementation of ReadFile.
    
    
    * @see https://pkg.go.dev/io/fs/#ReadFileFS
**/
@:eager typedef ReadFileFS = go._internal.io.fs.Fs_readfilefs.ReadFileFS;
/**
    * A StatFS is a file system with a Stat method.
    
    
    * @see https://pkg.go.dev/io/fs/#StatFS
**/
@:eager typedef StatFS = go._internal.io.fs.Fs_statfs.StatFS;
/**
    * A SubFS is a file system with a Sub method.
    
    
    * @see https://pkg.go.dev/io/fs/#SubFS
**/
@:eager typedef SubFS = go._internal.io.fs.Fs_subfs.SubFS;
/**
    * PathError records an error and the operation and file path that caused it.
    
    
    * @see https://pkg.go.dev/io/fs/#PathError
**/
@:eager typedef PathError = go._internal.io.fs.Fs_patherror.PathError;
/**
    * A FileMode represents a file's mode and permission bits.
    * The bits have the same definition on all systems, so that
    * information about files can be moved from one system
    * to another portably. Not all bits apply to all systems.
    * The only required bit is ModeDir for directories.
    * @see https://pkg.go.dev/io/fs/#FileMode
**/
@:eager typedef FileMode = go._internal.io.fs.Fs_filemode.FileMode;
/**
    * WalkDirFunc is the type of the function called by WalkDir to visit
    * each file or directory.
    * 
    * The path argument contains the argument to WalkDir as a prefix.
    * That is, if WalkDir is called with root argument "dir" and finds a file
    * named "a" in that directory, the walk function will be called with
    * argument "dir/a".
    * 
    * The d argument is the fs.DirEntry for the named path.
    * 
    * The error result returned by the function controls how WalkDir
    * continues. If the function returns the special value SkipDir, WalkDir
    * skips the current directory (path if d.IsDir() is true, otherwise
    * path's parent directory). If the function returns the special value
    * SkipAll, WalkDir skips all remaining files and directories. Otherwise,
    * if the function returns a non-nil error, WalkDir stops entirely and
    * returns that error.
    * 
    * The err argument reports an error related to path, signaling that
    * WalkDir will not walk into that directory. The function can decide how
    * to handle that error; as described earlier, returning the error will
    * cause WalkDir to stop walking the entire tree.
    * 
    * WalkDir calls the function with a non-nil err argument in two cases.
    * 
    * First, if the initial fs.Stat on the root directory fails, WalkDir
    * calls the function with path set to root, d set to nil, and err set to
    * the error from fs.Stat.
    * 
    * Second, if a directory's ReadDir method fails, WalkDir calls the
    * function with path set to the directory's path, d set to an
    * fs.DirEntry describing the directory, and err set to the error from
    * ReadDir. In this second case, the function is called twice with the
    * path of the directory: the first call is before the directory read is
    * attempted and has err set to nil, giving the function a chance to
    * return SkipDir or SkipAll and avoid the ReadDir entirely. The second call
    * is after a failed ReadDir and reports the error from ReadDir.
    * (If ReadDir succeeds, there is no second call.)
    * 
    * The differences between WalkDirFunc compared to filepath.WalkFunc are:
    * 
    *   - The second argument has type fs.DirEntry instead of fs.FileInfo.
    *   - The function is called before reading a directory, to allow SkipDir
    *     or SkipAll to bypass the directory read entirely or skip all remaining
    *     files and directories respectively.
    *   - If a directory read fails, the function is called a second time
    *     for that directory to report the error.
    * @see https://pkg.go.dev/io/fs/#WalkDirFunc
**/
@:eager typedef WalkDirFunc = go._internal.io.fs.Fs_walkdirfunc.WalkDirFunc;
@:eager typedef PathError_asInterface = go._internal.io.fs.Fs_patherror_asinterface.PathError_asInterface;
@:eager typedef PathErrorPointer = go._internal.io.fs.Fs_patherrorpointer.PathErrorPointer;
@:eager typedef FileMode_asInterface = go._internal.io.fs.Fs_filemode_asinterface.FileMode_asInterface;
@:eager typedef FileModePointer = go._internal.io.fs.Fs_filemodepointer.FileModePointer;
@:eager typedef WalkDirFunc_asInterface = go._internal.io.fs.Fs_walkdirfunc_asinterface.WalkDirFunc_asInterface;
@:eager typedef WalkDirFuncPointer = go._internal.io.fs.Fs_walkdirfuncpointer.WalkDirFuncPointer;
@:eager typedef PathErrorPointer_asInterface = go._internal.io.fs.Fs_patherrorpointer_asinterface.PathErrorPointer_asInterface;
@:eager typedef PathErrorPointerPointer = go._internal.io.fs.Fs_patherrorpointerpointer.PathErrorPointerPointer;
@:eager typedef FileModePointer_asInterface = go._internal.io.fs.Fs_filemodepointer_asinterface.FileModePointer_asInterface;
@:eager typedef FileModePointerPointer = go._internal.io.fs.Fs_filemodepointerpointer.FileModePointerPointer;
@:eager typedef WalkDirFuncPointer_asInterface = go._internal.io.fs.Fs_walkdirfuncpointer_asinterface.WalkDirFuncPointer_asInterface;
@:eager typedef WalkDirFuncPointerPointer = go._internal.io.fs.Fs_walkdirfuncpointerpointer.WalkDirFuncPointerPointer;
/**
    * Package fs defines basic interfaces to a file system.
    * A file system can be provided by the host operating system
    * but also by other packages.
**/
class Fs {
    /**
        * FormatFileInfo returns a formatted version of info for human readability.
        * Implementations of FileInfo can call this from a String method.
        * The output for a file named "hello.go", 100 bytes, mode 0o644, created
        * January 1, 1970 at noon is
        * 
        * 	-rw-r--r-- 100 1970-01-01 12:00:00 hello.go
        * @see https://pkg.go.dev/io/fs/#FormatFileInfo
    **/
    static public inline function formatFileInfo(_info:FileInfo):go.GoString return go._internal.io.fs.Fs_formatfileinfo.formatFileInfo(_info);
    /**
        * FormatDirEntry returns a formatted version of dir for human readability.
        * Implementations of DirEntry can call this from a String method.
        * The outputs for a directory named subdir and a file named hello.go are:
        * 
        * 	d subdir/
        * 	- hello.go
        * @see https://pkg.go.dev/io/fs/#FormatDirEntry
    **/
    static public inline function formatDirEntry(_dir:DirEntry):go.GoString return go._internal.io.fs.Fs_formatdirentry.formatDirEntry(_dir);
    /**
        * ValidPath reports whether the given path name
        * is valid for use in a call to Open.
        * 
        * Path names passed to open are UTF-8-encoded,
        * unrooted, slash-separated sequences of path elements, like “x/y/z”.
        * Path names must not contain an element that is “.” or “..” or the empty string,
        * except for the special case that the root directory is named “.”.
        * Paths must not start or end with a slash: “/x” and “x/” are invalid.
        * 
        * Note that paths are slash-separated on all systems, even Windows.
        * Paths containing other characters such as backslash and colon
        * are accepted as valid, but those characters must never be
        * interpreted by an FS implementation as path element separators.
        * @see https://pkg.go.dev/io/fs/#ValidPath
    **/
    static public inline function validPath(_name:go.GoString):Bool return go._internal.io.fs.Fs_validpath.validPath(_name);
    /**
        * Glob returns the names of all files matching pattern or nil
        * if there is no matching file. The syntax of patterns is the same
        * as in path.Match. The pattern may describe hierarchical names such as
        * usr/bin/ed.
        * 
        * Glob ignores file system errors such as I/O errors reading directories.
        * The only possible returned error is path.ErrBadPattern, reporting that
        * the pattern is malformed.
        * 
        * If fs implements GlobFS, Glob calls fs.Glob.
        * Otherwise, Glob uses ReadDir to traverse the directory tree
        * and look for matches for the pattern.
        * @see https://pkg.go.dev/io/fs/#Glob
    **/
    static public inline function glob(_fsys:FS, _pattern:go.GoString):{ var _0 : go.Slice<go.GoString>; var _1 : go.Error; } return go._internal.io.fs.Fs_glob.glob(_fsys, _pattern);
    /**
        * ReadDir reads the named directory
        * and returns a list of directory entries sorted by filename.
        * 
        * If fs implements ReadDirFS, ReadDir calls fs.ReadDir.
        * Otherwise ReadDir calls fs.Open and uses ReadDir and Close
        * on the returned file.
        * @see https://pkg.go.dev/io/fs/#ReadDir
    **/
    static public inline function readDir(_fsys:FS, _name:go.GoString):{ var _0 : go.Slice<go._internal.io.fs.Fs_direntry.DirEntry>; var _1 : go.Error; } return go._internal.io.fs.Fs_readdir.readDir(_fsys, _name);
    /**
        * FileInfoToDirEntry returns a DirEntry that returns information from info.
        * If info is nil, FileInfoToDirEntry returns nil.
        * @see https://pkg.go.dev/io/fs/#FileInfoToDirEntry
    **/
    static public inline function fileInfoToDirEntry(_info:FileInfo):go._internal.io.fs.Fs_direntry.DirEntry return go._internal.io.fs.Fs_fileinfotodirentry.fileInfoToDirEntry(_info);
    /**
        * ReadFile reads the named file from the file system fs and returns its contents.
        * A successful call returns a nil error, not io.EOF.
        * (Because ReadFile reads the whole file, the expected EOF
        * from the final Read is not treated as an error to be reported.)
        * 
        * If fs implements ReadFileFS, ReadFile calls fs.ReadFile.
        * Otherwise ReadFile calls fs.Open and uses Read and Close
        * on the returned file.
        * @see https://pkg.go.dev/io/fs/#ReadFile
    **/
    static public inline function readFile(_fsys:FS, _name:go.GoString):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return go._internal.io.fs.Fs_readfile.readFile(_fsys, _name);
    /**
        * Stat returns a FileInfo describing the named file from the file system.
        * 
        * If fs implements StatFS, Stat calls fs.Stat.
        * Otherwise, Stat opens the file to stat it.
        * @see https://pkg.go.dev/io/fs/#Stat
    **/
    static public inline function stat(_fsys:FS, _name:go.GoString):{ var _0 : go._internal.io.fs.Fs_fileinfo.FileInfo; var _1 : go.Error; } return go._internal.io.fs.Fs_stat.stat(_fsys, _name);
    /**
        * Sub returns an FS corresponding to the subtree rooted at fsys's dir.
        * 
        * If dir is ".", Sub returns fsys unchanged.
        * Otherwise, if fs implements SubFS, Sub returns fsys.Sub(dir).
        * Otherwise, Sub returns a new FS implementation sub that,
        * in effect, implements sub.Open(name) as fsys.Open(path.Join(dir, name)).
        * The implementation also translates calls to ReadDir, ReadFile, and Glob appropriately.
        * 
        * Note that Sub(os.DirFS("/"), "prefix") is equivalent to os.DirFS("/prefix")
        * and that neither of them guarantees to avoid operating system
        * accesses outside "/prefix", because the implementation of os.DirFS
        * does not check for symbolic links inside "/prefix" that point to
        * other directories. That is, os.DirFS is not a general substitute for a
        * chroot-style security mechanism, and Sub does not change that fact.
        * @see https://pkg.go.dev/io/fs/#Sub
    **/
    static public inline function sub(_fsys:FS, _dir:go.GoString):{ var _0 : go._internal.io.fs.Fs_fs.FS; var _1 : go.Error; } return go._internal.io.fs.Fs_sub.sub(_fsys, _dir);
    /**
        * WalkDir walks the file tree rooted at root, calling fn for each file or
        * directory in the tree, including root.
        * 
        * All errors that arise visiting files and directories are filtered by fn:
        * see the fs.WalkDirFunc documentation for details.
        * 
        * The files are walked in lexical order, which makes the output deterministic
        * but requires WalkDir to read an entire directory into memory before proceeding
        * to walk that directory.
        * 
        * WalkDir does not follow symbolic links found in directories,
        * but if root itself is a symbolic link, its target will be walked.
        * @see https://pkg.go.dev/io/fs/#WalkDir
    **/
    static public inline function walkDir(_fsys:FS, _root:go.GoString, _fn:WalkDirFunc):go.Error return go._internal.io.fs.Fs_walkdir.walkDir(_fsys, _root, _fn);
}
