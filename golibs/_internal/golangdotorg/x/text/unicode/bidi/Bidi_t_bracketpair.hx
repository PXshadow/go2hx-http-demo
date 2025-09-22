package _internal.golangdotorg.x.text.unicode.bidi;
import go._internal.bytes.Bytes;
import go._internal.container.list.List;
import go._internal.fmt.Fmt;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
import go._internal.log.Log;
@:structInit @:using(_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_bracketpair_static_extension.T_bracketPair_static_extension) @:using(_internal.golangdotorg.x.text.unicode.bidi.Bidi_t_bracketpair_static_extension.T_bracketPair_static_extension) class T_bracketPair {
    public var _opener : go.GoInt = 0;
    public var _closer : go.GoInt = 0;
    public function new(?_opener:go.GoInt, ?_closer:go.GoInt) {
        if (_opener != null) this._opener = _opener;
        if (_closer != null) this._closer = _closer;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_opener", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "_closer", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }])));
    public function __copy__() {
        return new T_bracketPair(_opener, _closer);
    }
}
