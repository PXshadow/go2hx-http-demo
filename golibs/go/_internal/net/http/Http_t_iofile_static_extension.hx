package go._internal.net.http;
import go._internal.errors.Errors;
import go._internal.strings.Strings;
import go._internal.time.Time;
import go._internal.os.Os;
import go._internal.bufio.Bufio;
import go._internal.syscall.js.Js;
import go._internal.internal.godebug.Godebug;
import go._internal.net.http.internal.Internal;
import go._internal.reflect.Reflect;
import go._internal.io.Io;
import go._internal.log.Log;
import go._internal.fmt.Fmt;
import go._internal.context.Context;
import go._internal.encoding.base64.Base64;
import go._internal.net.http.internal.ascii.Ascii;
import go._internal.net.textproto.Textproto;
import go._internal.strconv.Strconv;
import go._internal.net.Net;
import go._internal.io.fs.Fs;
import go._internal.sort.Sort;
import go._internal.mime.Mime;
import go._internal.path.filepath.Filepath;
import go._internal.mime.multipart.Multipart;
import go._internal.path.Path;
import go._internal.encoding.binary.Binary;
import go._internal.runtime.Runtime;
import go._internal.bytes.Bytes;
import _internal.golangdotorg.x.net.http.httpguts.Httpguts;
import _internal.golangdotorg.x.net.idna.Idna;
import go._internal.net.http.httptrace.Httptrace;
import go._internal.net.url.Url;
import _internal.golangdotorg.x.net.http.httpproxy.Httpproxy;
import _internal.golangdotorg.x.net.http2.hpack.Hpack;
import go._internal.sync.atomic_.Atomic_;
import go._internal.math.rand.Rand;
import go._internal.sync.Sync;
import go._internal.compress.gzip.Gzip;
import go._internal.crypto.tls.Tls;
import go._internal.container.list.List;
import go._internal.internal.safefilepath.Safefilepath;
@:keep @:allow(go._internal.net.http.Http.T_ioFile_asInterface) class T_ioFile_static_extension {
    @:keep
    @:tdfield
    static public function readdir( _f:go._internal.net.http.Http_t_iofile.T_ioFile, _count:go.GoInt):{ var _0 : go.Slice<go._internal.io.fs.Fs_fileinfo.FileInfo>; var _1 : go.Error; } {
        @:recv var _f:go._internal.net.http.Http_t_iofile.T_ioFile = _f?.__copy__();
        var __tmp__ = @:castTranslate try {
            { _0 : (go.Go.typeAssert(({
                final __t__ = _f._file;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotfsdotfs_filedotfile.__type__godot_internaldotiodotfsdotFs_filedotFile)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }), _internal.gotype.Gotype___type__godot_internaldotiodotfsdotfs_readdirfiledotreaddirfile.__type__godot_internaldotiodotfsdotFs_readdirfiledotReadDirFile) : go._internal.io.fs.Fs_readdirfile.ReadDirFile), _1 : true };
        } catch(__exception__) {
            { _0 : (null : go._internal.io.fs.Fs_readdirfile.ReadDirFile), _1 : false };
        }, _d = __tmp__._0, _ok = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L810"
        if (!_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L811"
            return { _0 : (null : go.Slice<go._internal.io.fs.Fs_fileinfo.FileInfo>), _1 : go._internal.net.http.Http__errmissingreaddir._errMissingReadDir };
        };
        var _list:go.Slice<go._internal.io.fs.Fs_fileinfo.FileInfo> = (null : go.Slice<go._internal.io.fs.Fs_fileinfo.FileInfo>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L814"
        while (true) {
            var __tmp__ = _d.readDir((_count - (_list.length) : go.GoInt)), _dirs:go.Slice<go._internal.io.fs.Fs_direntry.DirEntry> = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L816"
            if (_dirs != null) for (__12 => _dir in _dirs) {
                var __tmp__ = _dir.info(), _info:go._internal.io.fs.Fs_fileinfo.FileInfo = __tmp__._0, _err:go.Error = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L818"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L820"
                    continue;
                };
                _list = (_list.__append__(_info) : go.Slice<go._internal.io.fs.Fs_fileinfo.FileInfo>);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L824"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L825"
                return { _0 : _list, _1 : _err };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L827"
            if (((_count < (0 : go.GoInt) : Bool) || ((_list.length) >= _count : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L828"
                break;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L831"
        return { _0 : _list, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function readDir( _f:go._internal.net.http.Http_t_iofile.T_ioFile, _count:go.GoInt):{ var _0 : go.Slice<go._internal.io.fs.Fs_direntry.DirEntry>; var _1 : go.Error; } {
        @:recv var _f:go._internal.net.http.Http_t_iofile.T_ioFile = _f?.__copy__();
        var __tmp__ = @:castTranslate try {
            { _0 : (go.Go.typeAssert(({
                final __t__ = _f._file;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotfsdotfs_filedotfile.__type__godot_internaldotiodotfsdotFs_filedotFile)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }), _internal.gotype.Gotype___type__godot_internaldotiodotfsdotfs_readdirfiledotreaddirfile.__type__godot_internaldotiodotfsdotFs_readdirfiledotReadDirFile) : go._internal.io.fs.Fs_readdirfile.ReadDirFile), _1 : true };
        } catch(__exception__) {
            { _0 : (null : go._internal.io.fs.Fs_readdirfile.ReadDirFile), _1 : false };
        }, _d = __tmp__._0, _ok = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L802"
        if (!_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L803"
            return { _0 : (null : go.Slice<go._internal.io.fs.Fs_direntry.DirEntry>), _1 : go._internal.net.http.Http__errmissingreaddir._errMissingReadDir };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L805"
        return _d.readDir(_count);
    }
    @:keep
    @:tdfield
    static public function seek( _f:go._internal.net.http.Http_t_iofile.T_ioFile, _offset:go.GoInt64, _whence:go.GoInt):{ var _0 : go.GoInt64; var _1 : go.Error; } {
        @:recv var _f:go._internal.net.http.Http_t_iofile.T_ioFile = _f?.__copy__();
        var __tmp__ = @:castTranslate try {
            { _0 : (go.Go.typeAssert(({
                final __t__ = _f._file;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotfsdotfs_filedotfile.__type__godot_internaldotiodotfsdotFs_filedotFile)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }), _internal.gotype.Gotype___type__godot_internaldotiodotio_seekerdotseeker.__type__godot_internaldotiodotIo_seekerdotSeeker) : go._internal.io.Io_seeker.Seeker), _1 : true };
        } catch(__exception__) {
            { _0 : (null : go._internal.io.Io_seeker.Seeker), _1 : false };
        }, _s = __tmp__._0, _ok = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L794"
        if (!_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L795"
            return { _0 : (0i64 : go.GoInt64), _1 : go._internal.net.http.Http__errmissingseek._errMissingSeek };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L797"
        return _s.seek(_offset, _whence);
    }
    @:keep
    @:tdfield
    static public function stat( _f:go._internal.net.http.Http_t_iofile.T_ioFile):{ var _0 : go._internal.io.fs.Fs_fileinfo.FileInfo; var _1 : go.Error; } {
        @:recv var _f:go._internal.net.http.Http_t_iofile.T_ioFile = _f?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L787"
        return _f._file.stat();
    }
    @:keep
    @:tdfield
    static public function read( _f:go._internal.net.http.Http_t_iofile.T_ioFile, _b:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _f:go._internal.net.http.Http_t_iofile.T_ioFile = _f?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L786"
        return _f._file.read(_b);
    }
    @:keep
    @:tdfield
    static public function close( _f:go._internal.net.http.Http_t_iofile.T_ioFile):go.Error {
        @:recv var _f:go._internal.net.http.Http_t_iofile.T_ioFile = _f?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L785"
        return _f._file.close();
    }
}
