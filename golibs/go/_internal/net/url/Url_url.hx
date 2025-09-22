package go._internal.net.url;
import go._internal.errors.Errors;
import go._internal.strings.Strings;
import go._internal.fmt.Fmt;
import go._internal.path.Path;
import go._internal.strconv.Strconv;
import go._internal.sort.Sort;
@:structInit @:using(go._internal.net.url.Url_url_static_extension.URL_static_extension) @:using(go._internal.net.url.Url_url_static_extension.URL_static_extension) class URL {
    public var scheme : go.GoString = "";
    public var opaque : go.GoString = "";
    public var user : go.Ref<go._internal.net.url.Url_userinfo.Userinfo> = (null : go.Ref<go._internal.net.url.Url_userinfo.Userinfo>);
    public var host : go.GoString = "";
    public var path : go.GoString = "";
    public var rawPath : go.GoString = "";
    public var omitHost : Bool = false;
    public var forceQuery : Bool = false;
    public var rawQuery : go.GoString = "";
    public var fragment : go.GoString = "";
    public var rawFragment : go.GoString = "";
    public function new(?scheme:go.GoString, ?opaque:go.GoString, ?user:go.Ref<go._internal.net.url.Url_userinfo.Userinfo>, ?host:go.GoString, ?path:go.GoString, ?rawPath:go.GoString, ?omitHost:Bool, ?forceQuery:Bool, ?rawQuery:go.GoString, ?fragment:go.GoString, ?rawFragment:go.GoString) {
        if (scheme != null) this.scheme = scheme;
        if (opaque != null) this.opaque = opaque;
        if (user != null) this.user = user;
        if (host != null) this.host = host;
        if (path != null) this.path = path;
        if (rawPath != null) this.rawPath = rawPath;
        if (omitHost != null) this.omitHost = omitHost;
        if (forceQuery != null) this.forceQuery = forceQuery;
        if (rawQuery != null) this.rawQuery = rawQuery;
        if (fragment != null) this.fragment = fragment;
        if (rawFragment != null) this.rawFragment = rawFragment;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([
{ name : "scheme", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false },
{ name : "opaque", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false },
{ name : "user", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdoturldoturl_userinfodotuserinfo.__type__godot_internaldotnetdoturldotUrl_userinfodotUserinfo }) }, optional : false },
{ name : "host", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false },
{ name : "path", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false },
{ name : "rawPath", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false },
{ name : "omitHost", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "forceQuery", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "rawQuery", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false },
{ name : "fragment", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false },
{ name : "rawFragment", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }])));
    public function __copy__() {
        return new URL(
scheme,
opaque,
user,
host,
path,
rawPath,
omitHost,
forceQuery,
rawQuery,
fragment,
rawFragment);
    }
}
