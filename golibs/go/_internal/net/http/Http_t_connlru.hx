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
@:structInit @:using(go._internal.net.http.Http_t_connlru_static_extension.T_connLRU_static_extension) @:using(go._internal.net.http.Http_t_connlru_static_extension.T_connLRU_static_extension) class T_connLRU {
    public var _ll : go.Ref<go._internal.container.list.List_list.List> = (null : go.Ref<go._internal.container.list.List_list.List>);
    public var _m : go.GoMap<go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>, go.Ref<go._internal.container.list.List_element.Element>> = (null : go.GoMap<go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>, go.Ref<go._internal.container.list.List_element.Element>>);
    public function new(?_ll:go.Ref<go._internal.container.list.List_list.List>, ?_m:go.GoMap<go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>, go.Ref<go._internal.container.list.List_element.Element>>) {
        if (_ll != null) this._ll = _ll;
        if (_m != null) this._m = _m;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_ll", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcontainerdotlistdotlist_listdotlist.__type__godot_internaldotcontainerdotlistdotList_listdotList }) }, optional : false }, { name : "_m", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.mapType({ get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_persistconndott_persistconn.__type__godot_internaldotnetdothttpdotHttp_t_persistconndotT_persistConn }) }, { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcontainerdotlistdotlist_elementdotelement.__type__godot_internaldotcontainerdotlistdotList_elementdotElement }) }) }, optional : false }])));
    public function __copy__() {
        return new T_connLRU(_ll, _m);
    }
}
