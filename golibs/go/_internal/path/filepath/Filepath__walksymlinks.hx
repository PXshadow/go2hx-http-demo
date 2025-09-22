package go._internal.path.filepath;
import go._internal.errors.Errors;
import go._internal.io.fs.Fs;
import go._internal.os.Os;
import go._internal.strings.Strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
function _walkSymlinks(_path:go.GoString):{ var _0 : go.GoString; var _1 : go.Error; } {
        var _volLen = (go._internal.path.filepath.Filepath__volumenamelen._volumeNameLen(_path?.__copy__()) : go.GoInt);
        var _pathSeparator = ((47 : go.GoInt32) : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/symlink.go#L19"
        if (((_volLen < (_path.length) : Bool) && go._internal.os.Os_ispathseparator.isPathSeparator(_path[(_volLen : go.GoInt)]) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/symlink.go#L20"
            _volLen++;
        };
        var _vol = ((_path.__slice__(0, _volLen) : go.GoString)?.__copy__() : go.GoString);
        var _dest = (_vol?.__copy__() : go.GoString);
        var _linksWalked = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/symlink.go#L25"
        {
            var __tv0 = (_volLen : go.GoInt), __tv1 = (_volLen : go.GoInt);
var _end = __tv1, _start = __tv0;
            while ((_start < (_path.length) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/symlink.go#L26"
                while (((_start < (_path.length) : Bool) && go._internal.os.Os_ispathseparator.isPathSeparator(_path[(_start : go.GoInt)]) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/symlink.go#L27"
                    _start++;
                };
_end = _start;
//"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/symlink.go#L30"
                while (((_end < (_path.length) : Bool) && !go._internal.os.Os_ispathseparator.isPathSeparator(_path[(_end : go.GoInt)]) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/symlink.go#L31"
                    _end++;
                };
var _isWindowsDot = (false && ((_path.__slice__(go._internal.path.filepath.Filepath__volumenamelen._volumeNameLen(_path.__copy__())) : go.GoString) == ("." : go.GoString)) : Bool);
//"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/symlink.go#L40"
                if (_end == (_start)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/symlink.go#L42"
                    break;
                } else if ((((_path.__slice__(_start, _end) : go.GoString) == ("." : go.GoString)) && !_isWindowsDot : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/symlink.go#L45"
                    {
                        _start = _end;
                        continue;
                    };
                } else if ((_path.__slice__(_start, _end) : go.GoString) == ((".." : go.GoString))) {
                    var _r:go.GoInt = (0 : go.GoInt);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/symlink.go#L53"
                    {
                        _r = ((_dest.length) - (1 : go.GoInt) : go.GoInt);
                        while ((_r >= _volLen : Bool)) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/symlink.go#L54"
                            if (go._internal.os.Os_ispathseparator.isPathSeparator(_dest[(_r : go.GoInt)])) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/symlink.go#L55"
                                break;
                            };
                            _r--;
                        };
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/symlink.go#L58"
                    if (((_r < _volLen : Bool) || ((_dest.__slice__((_r + (1 : go.GoInt) : go.GoInt)) : go.GoString) == (".." : go.GoString)) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/symlink.go#L63"
                        if (((_dest.length) > _volLen : Bool)) {
                            _dest = (_dest + (_pathSeparator).__copy__() : go.GoString);
                        };
                        _dest = (_dest + ((".." : go.GoString)).__copy__() : go.GoString);
                    } else {
                        _dest = (_dest.__slice__(0, _r) : go.GoString).__copy__();
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/symlink.go#L71"
                    {
                        _start = _end;
                        continue;
                    };
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/symlink.go#L76"
                if ((((_dest.length) > go._internal.path.filepath.Filepath__volumenamelen._volumeNameLen(_dest.__copy__()) : Bool) && !go._internal.os.Os_ispathseparator.isPathSeparator(_dest[((_dest.length) - (1 : go.GoInt) : go.GoInt)]) : Bool)) {
                    _dest = (_dest + (_pathSeparator).__copy__() : go.GoString);
                };
_dest = (_dest + ((_path.__slice__(_start, _end) : go.GoString)).__copy__() : go.GoString);
var __tmp__ = go._internal.os.Os_lstat.lstat(_dest.__copy__()), _fi:go._internal.io.fs.Fs_fileinfo.FileInfo = __tmp__._0, _err:go.Error = __tmp__._1;
//"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/symlink.go#L85"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/symlink.go#L86"
                    return { _0 : (go.Go.str() : go.GoString).__copy__(), _1 : _err };
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/symlink.go#L89"
                if ((_fi.mode() & (134217728u32 : go._internal.io.fs.Fs_filemode.FileMode) : go._internal.io.fs.Fs_filemode.FileMode) == ((0u32 : go._internal.io.fs.Fs_filemode.FileMode))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/symlink.go#L90"
                    if ((!_fi.mode().isDir() && (_end < (_path.length) : Bool) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/symlink.go#L91"
                        return { _0 : (go.Go.str() : go.GoString).__copy__(), _1 : go.Go.asInterface((new go.GoUIntptr(20) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno) };
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/symlink.go#L93"
                    {
                        _start = _end;
                        continue;
                    };
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/symlink.go#L98"
                _linksWalked++;
//"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/symlink.go#L99"
                if ((_linksWalked > (255 : go.GoInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/symlink.go#L100"
                    return { _0 : (go.Go.str() : go.GoString).__copy__(), _1 : go._internal.errors.Errors_new_.new_(("EvalSymlinks: too many links" : go.GoString)) };
                };
var __tmp__ = go._internal.os.Os_readlink.readlink(_dest.__copy__()), _link:go.GoString = __tmp__._0, _err:go.Error = __tmp__._1;
//"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/symlink.go#L104"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/symlink.go#L105"
                    return { _0 : (go.Go.str() : go.GoString).__copy__(), _1 : _err };
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/symlink.go#L108"
                if ((_isWindowsDot && !go._internal.path.filepath.Filepath_isabs.isAbs(_link.__copy__()) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/symlink.go#L111"
                    break;
                };
_path = (_link + (_path.__slice__(_end) : go.GoString).__copy__() : go.GoString).__copy__();
var _v = (go._internal.path.filepath.Filepath__volumenamelen._volumeNameLen(_link.__copy__()) : go.GoInt);
//"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/symlink.go#L117"
                if ((_v > (0 : go.GoInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/symlink.go#L119"
                    if (((_v < (_link.length) : Bool) && go._internal.os.Os_ispathseparator.isPathSeparator(_link[(_v : go.GoInt)]) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/symlink.go#L120"
                        _v++;
                    };
                    _vol = (_link.__slice__(0, _v) : go.GoString).__copy__();
                    _dest = _vol.__copy__();
                    _end = (_vol.length);
                } else if ((((_link.length) > (0 : go.GoInt) : Bool) && go._internal.os.Os_ispathseparator.isPathSeparator(_link[(0 : go.GoInt)]) : Bool)) {
                    _dest = (_link.__slice__(0, (1 : go.GoInt)) : go.GoString).__copy__();
                    _end = (1 : go.GoInt);
                    _vol = (_link.__slice__(0, (1 : go.GoInt)) : go.GoString).__copy__();
                    _volLen = (1 : go.GoInt);
                } else {
                    var _r:go.GoInt = (0 : go.GoInt);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/symlink.go#L135"
                    {
                        _r = ((_dest.length) - (1 : go.GoInt) : go.GoInt);
                        while ((_r >= _volLen : Bool)) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/symlink.go#L136"
                            if (go._internal.os.Os_ispathseparator.isPathSeparator(_dest[(_r : go.GoInt)])) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/symlink.go#L137"
                                break;
                            };
                            _r--;
                        };
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/symlink.go#L140"
                    if ((_r < _volLen : Bool)) {
                        _dest = _vol.__copy__();
                    } else {
                        _dest = (_dest.__slice__(0, _r) : go.GoString).__copy__();
                    };
                    _end = (0 : go.GoInt);
                };
                _start = _end;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/path/filepath/symlink.go#L148"
        return { _0 : go._internal.path.filepath.Filepath_clean.clean(_dest?.__copy__())?.__copy__(), _1 : (null : go.Error) };
    }
