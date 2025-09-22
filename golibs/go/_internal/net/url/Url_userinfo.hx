package go._internal.net.url;
import go._internal.errors.Errors;
import go._internal.strings.Strings;
import go._internal.fmt.Fmt;
import go._internal.path.Path;
import go._internal.strconv.Strconv;
import go._internal.sort.Sort;
@:structInit @:using(go._internal.net.url.Url_userinfo_static_extension.Userinfo_static_extension) @:using(go._internal.net.url.Url_userinfo_static_extension.Userinfo_static_extension) class Userinfo {
    public var _username : go.GoString = "";
    public var _password : go.GoString = "";
    public var _passwordSet : Bool = false;
    public function new(?_username:go.GoString, ?_password:go.GoString, ?_passwordSet:Bool) {
        if (_username != null) this._username = _username;
        if (_password != null) this._password = _password;
        if (_passwordSet != null) this._passwordSet = _passwordSet;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_username", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "_password", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "_passwordSet", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }])));
    public function __copy__() {
        return new Userinfo(_username, _password, _passwordSet);
    }
}
