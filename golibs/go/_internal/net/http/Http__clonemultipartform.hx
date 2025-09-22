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
function _cloneMultipartForm(_f:go.Ref<go._internal.mime.multipart.Multipart_form.Form>):go.Ref<go._internal.mime.multipart.Multipart_form.Form> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/clone.go#L36"
        if (({
            final value = _f;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/clone.go#L37"
            return null;
        };
        var _f2 = (go.Go.setRef(({ value : (((@:checkr _f ?? throw "null pointer dereference").value : go._internal.net.http.Http_header.Header).clone() : go.GoMap<go.GoString, go.Slice<go.GoString>>) } : go._internal.mime.multipart.Multipart_form.Form), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmimedotmultipartdotmultipart_formdotform.__type__godot_internaldotmimedotmultipartdotMultipart_formdotForm })) : go.Ref<go._internal.mime.multipart.Multipart_form.Form>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/clone.go#L42"
        if ((@:checkr _f ?? throw "null pointer dereference").file != null) {
            var _m = (({
                final x = new go.GoMap.GoStringMap<go.Slice<go.Ref<go._internal.mime.multipart.Multipart_fileheader.FileHeader>>>();
                x.__defaultValue__ = () -> (null : go.Slice<go.Ref<go._internal.mime.multipart.Multipart_fileheader.FileHeader>>);
                {};
                x;
            } : go.GoMap<go.GoString, go.Slice<go.Ref<go._internal.mime.multipart.Multipart_fileheader.FileHeader>>>) : go.GoMap<go.GoString, go.Slice<go.Ref<go._internal.mime.multipart.Multipart_fileheader.FileHeader>>>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/clone.go#L44"
            if ((@:checkr _f ?? throw "null pointer dereference").file != null) for (_k => _vv in (@:checkr _f ?? throw "null pointer dereference").file) {
                var _vv2 = (new go.Slice<go.Ref<go._internal.mime.multipart.Multipart_fileheader.FileHeader>>((_vv.length : go.GoInt).toBasic(), 0) : go.Slice<go.Ref<go._internal.mime.multipart.Multipart_fileheader.FileHeader>>);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/clone.go#L46"
                if (_vv != null) for (_i => _v in _vv) {
                    _vv2[(_i : go.GoInt)] = go._internal.net.http.Http__clonemultipartfileheader._cloneMultipartFileHeader(_v);
                };
                _m[_k] = _vv2;
            };
            (@:checkr _f2 ?? throw "null pointer dereference").file = _m;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/clone.go#L53"
        return _f2;
    }
