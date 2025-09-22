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
@:structInit @:using(go._internal.net.http.Http_cookie_static_extension.Cookie_static_extension) @:using(go._internal.net.http.Http_cookie_static_extension.Cookie_static_extension) class Cookie {
    public var name : go.GoString = "";
    public var value : go.GoString = "";
    public var path : go.GoString = "";
    public var domain : go.GoString = "";
    public var expires : go._internal.time.Time_time.Time = ({} : go._internal.time.Time_time.Time);
    public var rawExpires : go.GoString = "";
    public var maxAge : go.GoInt = 0;
    public var secure : Bool = false;
    public var httpOnly : Bool = false;
    public var sameSite : go._internal.net.http.Http_samesite.SameSite = ((0 : go.GoInt) : go._internal.net.http.Http_samesite.SameSite);
    public var raw : go.GoString = "";
    public var unparsed : go.Slice<go.GoString> = (null : go.Slice<go.GoString>);
    public function new(?name:go.GoString, ?value:go.GoString, ?path:go.GoString, ?domain:go.GoString, ?expires:go._internal.time.Time_time.Time, ?rawExpires:go.GoString, ?maxAge:go.GoInt, ?secure:Bool, ?httpOnly:Bool, ?sameSite:go._internal.net.http.Http_samesite.SameSite, ?raw:go.GoString, ?unparsed:go.Slice<go.GoString>) {
        if (name != null) this.name = name;
        if (value != null) this.value = value;
        if (path != null) this.path = path;
        if (domain != null) this.domain = domain;
        if (expires != null) this.expires = expires;
        if (rawExpires != null) this.rawExpires = rawExpires;
        if (maxAge != null) this.maxAge = maxAge;
        if (secure != null) this.secure = secure;
        if (httpOnly != null) this.httpOnly = httpOnly;
        if (sameSite != null) this.sameSite = sameSite;
        if (raw != null) this.raw = raw;
        if (unparsed != null) this.unparsed = unparsed;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([
{ name : "name", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false },
{ name : "value", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false },
{ name : "path", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false },
{ name : "domain", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false },
{ name : "expires", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_timedottime.__type__godot_internaldottimedotTime_timedotTime }, optional : false },
{ name : "rawExpires", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false },
{ name : "maxAge", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false },
{ name : "secure", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "httpOnly", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "sameSite", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_samesitedotsamesite.__type__godot_internaldotnetdothttpdotHttp_samesitedotSameSite }, optional : false },
{ name : "raw", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false },
{ name : "unparsed", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }) }, optional : false }])));
    public function __copy__() {
        return new Cookie(
name,
value,
path,
domain,
expires,
rawExpires,
maxAge,
secure,
httpOnly,
sameSite,
raw,
unparsed);
    }
}
