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
function _dirList(_w:go._internal.net.http.Http_responsewriter.ResponseWriter, _r:go.Ref<go._internal.net.http.Http_request.Request>, _f:go._internal.net.http.Http_file.File):Void {
        var _dirs:go._internal.net.http.Http_t_anydirs.T_anyDirs = (null : go._internal.net.http.Http_t_anydirs.T_anyDirs);
        var _err:go.Error = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L136"
        {
            var __tmp__ = @:castTranslate try {
                { _0 : (go.Go.typeAssert(({
                    final __t__ = _f;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_filedotfile.__type__godot_internaldotnetdothttpdotHttp_filedotFile)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), _internal.gotype.Gotype___type__godot_internaldotiodotfsdotfs_readdirfiledotreaddirfile.__type__godot_internaldotiodotfsdotFs_readdirfiledotReadDirFile) : go._internal.io.fs.Fs_readdirfile.ReadDirFile), _1 : true };
            } catch(__exception__) {
                { _0 : (null : go._internal.io.fs.Fs_readdirfile.ReadDirFile), _1 : false };
            }, _d = __tmp__._0, _ok = __tmp__._1;
            if (_ok) {
                var _list:go._internal.net.http.Http_t_direntrydirs.T_dirEntryDirs = (new go._internal.net.http.Http_t_direntrydirs.T_dirEntryDirs(0, 0) : go._internal.net.http.Http_t_direntrydirs.T_dirEntryDirs);
                {
                    var __tmp__ = _d.readDir((-1 : go.GoInt));
                    _list = @:tmpset0 __tmp__._0;
                    _err = @:tmpset0 __tmp__._1;
                };
                _dirs = go.Go.asInterface(_list, _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_direntrydirsdott_direntrydirs.__type__godot_internaldotnetdothttpdotHttp_t_direntrydirsdotT_dirEntryDirs);
            } else {
                var _list:go._internal.net.http.Http_t_fileinfodirs.T_fileInfoDirs = (new go._internal.net.http.Http_t_fileinfodirs.T_fileInfoDirs(0, 0) : go._internal.net.http.Http_t_fileinfodirs.T_fileInfoDirs);
                {
                    var __tmp__ = _f.readdir((-1 : go.GoInt));
                    _list = @:tmpset0 __tmp__._0;
                    _err = @:tmpset0 __tmp__._1;
                };
                _dirs = go.Go.asInterface(_list, _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_fileinfodirsdott_fileinfodirs.__type__godot_internaldotnetdothttpdotHttp_t_fileinfodirsdotT_fileInfoDirs);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L146"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L147"
            go._internal.net.http.Http__logf._logf(_r, ("http: error reading directory: %v" : go.GoString), ({
                final __t__ = _err;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }));
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L148"
            go._internal.net.http.Http_error.error(_w, ("Error reading directory" : go.GoString), (500 : go.GoInt));
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L149"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L151"
        go._internal.sort.Sort_slice.slice(({
            final __t__ = _dirs;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_anydirsdott_anydirs.__type__godot_internaldotnetdothttpdotHttp_t_anydirsdotT_anyDirs)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        }), function(_i:go.GoInt, _j:go.GoInt):Bool {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L151"
            return (_dirs._name(_i) < _dirs._name(_j) : Bool);
        });
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L153"
        _w.header().set(("Content-Type" : go.GoString), ("text/html; charset=utf-8" : go.GoString));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L154"
        go._internal.fmt.Fmt_fprintf.fprintf(_w, ("<pre>\n" : go.GoString));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L155"
        {
            var __tv0 = (0 : go.GoInt), __tv1 = (_dirs._len() : go.GoInt);
var _n = __tv1, _i = __tv0;
            while ((_i < _n : Bool)) {
                var _name = (_dirs._name(_i).__copy__() : go.GoString);
//"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L157"
                if (_dirs._isDir(_i)) {
                    _name = (_name + (("/" : go.GoString)).__copy__() : go.GoString);
                };
var _url = ({ path : _name.__copy__() } : go._internal.net.url.Url_url.URL);
//"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L164"
                go._internal.fmt.Fmt_fprintf.fprintf(_w, ("<a href=\"%s\">%s</a>\n" : go.GoString), new go.AnyInterface((_url.string() : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))), new go.AnyInterface(go._internal.net.http.Http__htmlreplacer._htmlReplacer.replace(_name.__copy__()), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))));
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L166"
        go._internal.fmt.Fmt_fprintf.fprintf(_w, ("</pre>\n" : go.GoString));
    }
