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
@:structInit @:using(go._internal.net.http.Http_t_wantconnqueue_static_extension.T_wantConnQueue_static_extension) @:using(go._internal.net.http.Http_t_wantconnqueue_static_extension.T_wantConnQueue_static_extension) class T_wantConnQueue {
    public var _head : go.Slice<go.Ref<go._internal.net.http.Http_t_wantconn.T_wantConn>> = (null : go.Slice<go.Ref<go._internal.net.http.Http_t_wantconn.T_wantConn>>);
    public var _headPos : go.GoInt = 0;
    public var _tail : go.Slice<go.Ref<go._internal.net.http.Http_t_wantconn.T_wantConn>> = (null : go.Slice<go.Ref<go._internal.net.http.Http_t_wantconn.T_wantConn>>);
    public function new(?_head:go.Slice<go.Ref<go._internal.net.http.Http_t_wantconn.T_wantConn>>, ?_headPos:go.GoInt, ?_tail:go.Slice<go.Ref<go._internal.net.http.Http_t_wantconn.T_wantConn>>) {
        if (_head != null) this._head = _head;
        if (_headPos != null) this._headPos = _headPos;
        if (_tail != null) this._tail = _tail;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_head", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_wantconndott_wantconn.__type__godot_internaldotnetdothttpdotHttp_t_wantconndotT_wantConn }) }) }, optional : false }, { name : "_headPos", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "_tail", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_wantconndott_wantconn.__type__godot_internaldotnetdothttpdotHttp_t_wantconndotT_wantConn }) }) }, optional : false }])));
    public function __copy__() {
        return new T_wantConnQueue(_head, _headPos, _tail);
    }
}
