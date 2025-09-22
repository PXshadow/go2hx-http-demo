package go.net.url;
/**
    * Error reports an error and the operation and URL that caused it.
    
    
    * @see https://pkg.go.dev/net/url/#Error
**/
@:eager typedef Error = go._internal.net.url.Url_error.Error;
/**
    * A URL represents a parsed URL (technically, a URI reference).
    * 
    * The general form represented is:
    * 
    * 	[scheme:][//[userinfo@]host][/]path[?query][#fragment]
    * 
    * URLs that do not start with a slash after the scheme are interpreted as:
    * 
    * 	scheme:opaque[?query][#fragment]
    * 
    * Note that the Path field is stored in decoded form: /%47%6f%2f becomes /Go/.
    * A consequence is that it is impossible to tell which slashes in the Path were
    * slashes in the raw URL and which were %2f. This distinction is rarely important,
    * but when it is, the code should use the EscapedPath method, which preserves
    * the original encoding of Path.
    * 
    * The RawPath field is an optional field which is only set when the default
    * encoding of Path is different from the escaped path. See the EscapedPath method
    * for more details.
    * 
    * URL's String method uses the EscapedPath method to obtain the path.
    
    
    * @see https://pkg.go.dev/net/url/#URL
**/
@:eager typedef URL = go._internal.net.url.Url_url.URL;
/**
    * The Userinfo type is an immutable encapsulation of username and
    * password details for a URL. An existing Userinfo value is guaranteed
    * to have a username set (potentially empty, as allowed by RFC 2396),
    * and optionally a password.
    
    
    * @see https://pkg.go.dev/net/url/#Userinfo
**/
@:eager typedef Userinfo = go._internal.net.url.Url_userinfo.Userinfo;
/**
    
    * @see https://pkg.go.dev/net/url/#EscapeError
**/
@:eager typedef EscapeError = go._internal.net.url.Url_escapeerror.EscapeError;
/**
    
    * @see https://pkg.go.dev/net/url/#InvalidHostError
**/
@:eager typedef InvalidHostError = go._internal.net.url.Url_invalidhosterror.InvalidHostError;
/**
    * Values maps a string key to a list of values.
    * It is typically used for query parameters and form values.
    * Unlike in the http.Header map, the keys in a Values map
    * are case-sensitive.
    * @see https://pkg.go.dev/net/url/#Values
**/
@:eager typedef Values = go._internal.net.url.Url_values.Values;
@:eager typedef Error_asInterface = go._internal.net.url.Url_error_asinterface.Error_asInterface;
@:eager typedef ErrorPointer = go._internal.net.url.Url_errorpointer.ErrorPointer;
@:eager typedef URL_asInterface = go._internal.net.url.Url_url_asinterface.URL_asInterface;
@:eager typedef URLPointer = go._internal.net.url.Url_urlpointer.URLPointer;
@:eager typedef Userinfo_asInterface = go._internal.net.url.Url_userinfo_asinterface.Userinfo_asInterface;
@:eager typedef UserinfoPointer = go._internal.net.url.Url_userinfopointer.UserinfoPointer;
@:eager typedef EscapeError_asInterface = go._internal.net.url.Url_escapeerror_asinterface.EscapeError_asInterface;
@:eager typedef EscapeErrorPointer = go._internal.net.url.Url_escapeerrorpointer.EscapeErrorPointer;
@:eager typedef InvalidHostError_asInterface = go._internal.net.url.Url_invalidhosterror_asinterface.InvalidHostError_asInterface;
@:eager typedef InvalidHostErrorPointer = go._internal.net.url.Url_invalidhosterrorpointer.InvalidHostErrorPointer;
@:eager typedef Values_asInterface = go._internal.net.url.Url_values_asinterface.Values_asInterface;
@:eager typedef ValuesPointer = go._internal.net.url.Url_valuespointer.ValuesPointer;
@:eager typedef ErrorPointer_asInterface = go._internal.net.url.Url_errorpointer_asinterface.ErrorPointer_asInterface;
@:eager typedef ErrorPointerPointer = go._internal.net.url.Url_errorpointerpointer.ErrorPointerPointer;
@:eager typedef URLPointer_asInterface = go._internal.net.url.Url_urlpointer_asinterface.URLPointer_asInterface;
@:eager typedef URLPointerPointer = go._internal.net.url.Url_urlpointerpointer.URLPointerPointer;
@:eager typedef UserinfoPointer_asInterface = go._internal.net.url.Url_userinfopointer_asinterface.UserinfoPointer_asInterface;
@:eager typedef UserinfoPointerPointer = go._internal.net.url.Url_userinfopointerpointer.UserinfoPointerPointer;
@:eager typedef EscapeErrorPointer_asInterface = go._internal.net.url.Url_escapeerrorpointer_asinterface.EscapeErrorPointer_asInterface;
@:eager typedef EscapeErrorPointerPointer = go._internal.net.url.Url_escapeerrorpointerpointer.EscapeErrorPointerPointer;
@:eager typedef InvalidHostErrorPointer_asInterface = go._internal.net.url.Url_invalidhosterrorpointer_asinterface.InvalidHostErrorPointer_asInterface;
@:eager typedef InvalidHostErrorPointerPointer = go._internal.net.url.Url_invalidhosterrorpointerpointer.InvalidHostErrorPointerPointer;
@:eager typedef ValuesPointer_asInterface = go._internal.net.url.Url_valuespointer_asinterface.ValuesPointer_asInterface;
@:eager typedef ValuesPointerPointer = go._internal.net.url.Url_valuespointerpointer.ValuesPointerPointer;
/**
    * Package url parses URLs and implements query escaping.
**/
class Url {
    /**
        * QueryUnescape does the inverse transformation of QueryEscape,
        * converting each 3-byte encoded substring of the form "%AB" into the
        * hex-decoded byte 0xAB.
        * It returns an error if any % is not followed by two hexadecimal
        * digits.
        * @see https://pkg.go.dev/net/url/#QueryUnescape
    **/
    static public inline function queryUnescape(_s:go.GoString):{ var _0 : go.GoString; var _1 : go.Error; } return go._internal.net.url.Url_queryunescape.queryUnescape(_s);
    /**
        * PathUnescape does the inverse transformation of PathEscape,
        * converting each 3-byte encoded substring of the form "%AB" into the
        * hex-decoded byte 0xAB. It returns an error if any % is not followed
        * by two hexadecimal digits.
        * 
        * PathUnescape is identical to QueryUnescape except that it does not
        * unescape '+' to ' ' (space).
        * @see https://pkg.go.dev/net/url/#PathUnescape
    **/
    static public inline function pathUnescape(_s:go.GoString):{ var _0 : go.GoString; var _1 : go.Error; } return go._internal.net.url.Url_pathunescape.pathUnescape(_s);
    /**
        * QueryEscape escapes the string so it can be safely placed
        * inside a URL query.
        * @see https://pkg.go.dev/net/url/#QueryEscape
    **/
    static public inline function queryEscape(_s:go.GoString):go.GoString return go._internal.net.url.Url_queryescape.queryEscape(_s);
    /**
        * PathEscape escapes the string so it can be safely placed inside a URL path segment,
        * replacing special characters (including /) with %XX sequences as needed.
        * @see https://pkg.go.dev/net/url/#PathEscape
    **/
    static public inline function pathEscape(_s:go.GoString):go.GoString return go._internal.net.url.Url_pathescape.pathEscape(_s);
    /**
        * User returns a Userinfo containing the provided username
        * and no password set.
        * @see https://pkg.go.dev/net/url/#User
    **/
    static public inline function user(_username:go.GoString):go.Ref<go._internal.net.url.Url_userinfo.Userinfo> return go._internal.net.url.Url_user.user(_username);
    /**
        * UserPassword returns a Userinfo containing the provided username
        * and password.
        * 
        * This functionality should only be used with legacy web sites.
        * RFC 2396 warns that interpreting Userinfo this way
        * “is NOT RECOMMENDED, because the passing of authentication
        * information in clear text (such as URI) has proven to be a
        * security risk in almost every case where it has been used.”
        * @see https://pkg.go.dev/net/url/#UserPassword
    **/
    static public inline function userPassword(_username:go.GoString, _password:go.GoString):go.Ref<go._internal.net.url.Url_userinfo.Userinfo> return go._internal.net.url.Url_userpassword.userPassword(_username, _password);
    /**
        * Parse parses a raw url into a URL structure.
        * 
        * The url may be relative (a path, without a host) or absolute
        * (starting with a scheme). Trying to parse a hostname and path
        * without a scheme is invalid but may not necessarily return an
        * error, due to parsing ambiguities.
        * @see https://pkg.go.dev/net/url/#Parse
    **/
    static public inline function parse(_rawURL:go.GoString):{ var _0 : go.Ref<go._internal.net.url.Url_url.URL>; var _1 : go.Error; } return go._internal.net.url.Url_parse.parse(_rawURL);
    /**
        * ParseRequestURI parses a raw url into a URL structure. It assumes that
        * url was received in an HTTP request, so the url is interpreted
        * only as an absolute URI or an absolute path.
        * The string url is assumed not to have a #fragment suffix.
        * (Web browsers strip #fragment before sending the URL to a web server.)
        * @see https://pkg.go.dev/net/url/#ParseRequestURI
    **/
    static public inline function parseRequestURI(_rawURL:go.GoString):{ var _0 : go.Ref<go._internal.net.url.Url_url.URL>; var _1 : go.Error; } return go._internal.net.url.Url_parserequesturi.parseRequestURI(_rawURL);
    /**
        * ParseQuery parses the URL-encoded query string and returns
        * a map listing the values specified for each key.
        * ParseQuery always returns a non-nil map containing all the
        * valid query parameters found; err describes the first decoding error
        * encountered, if any.
        * 
        * Query is expected to be a list of key=value settings separated by ampersands.
        * A setting without an equals sign is interpreted as a key set to an empty
        * value.
        * Settings containing a non-URL-encoded semicolon are considered invalid.
        * @see https://pkg.go.dev/net/url/#ParseQuery
    **/
    static public inline function parseQuery(_query:go.GoString):{ var _0 : go._internal.net.url.Url_values.Values; var _1 : go.Error; } return go._internal.net.url.Url_parsequery.parseQuery(_query);
    /**
        * JoinPath returns a URL string with the provided path elements joined to
        * the existing path of base and the resulting path cleaned of any ./ or ../ elements.
        * @see https://pkg.go.dev/net/url/#JoinPath
    **/
    static public inline function joinPath(_base:go.GoString, _elem:haxe.Rest<go.GoString>):{ var _0 : go.GoString; var _1 : go.Error; } return go._internal.net.url.Url_joinpath.joinPath(_base, ...[for (i in _elem) i]);
}
