package go.net.http.internal.ascii;
class Ascii {
    /**
        * EqualFold is strings.EqualFold, ASCII only. It reports whether s and t
        * are equal, ASCII-case-insensitively.
        * @see https://pkg.go.dev/net/http/internal/ascii/#EqualFold
    **/
    static public inline function equalFold(_s:go.GoString, _t:go.GoString):Bool return go._internal.net.http.internal.ascii.Ascii_equalfold.equalFold(_s, _t);
    /**
        * IsPrint returns whether s is ASCII and printable according to
        * https://tools.ietf.org/html/rfc20#section-4.2.
        * @see https://pkg.go.dev/net/http/internal/ascii/#IsPrint
    **/
    static public inline function isPrint(_s:go.GoString):Bool return go._internal.net.http.internal.ascii.Ascii_isprint.isPrint(_s);
    /**
        * Is returns whether s is ASCII.
        * @see https://pkg.go.dev/net/http/internal/ascii/#Is_
    **/
    static public inline function is_(_s:go.GoString):Bool return go._internal.net.http.internal.ascii.Ascii_is_.is_(_s);
    /**
        * ToLower returns the lowercase version of s if s is ASCII and printable.
        * @see https://pkg.go.dev/net/http/internal/ascii/#ToLower
    **/
    static public inline function toLower(_s:go.GoString):{ var _0 : go.GoString; var _1 : Bool; } return go._internal.net.http.internal.ascii.Ascii_tolower.toLower(_s);
}
