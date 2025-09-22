package _internal.golangdotorg.x.net.idna;
import _internal.golangdotorg.x.text.secure.bidirule.Bidirule;
import go._internal.unicode.utf8.Utf8;
import go._internal.strings.Strings;
import go._internal.fmt.Fmt;
import _internal.golangdotorg.x.text.unicode.bidi.Bidi;
@:structInit @:using(_internal.golangdotorg.x.net.idna.Idna_t_labeliter_static_extension.T_labelIter_static_extension) @:using(_internal.golangdotorg.x.net.idna.Idna_t_labeliter_static_extension.T_labelIter_static_extension) class T_labelIter {
    public var _orig : go.GoString = "";
    public var _slice : go.Slice<go.GoString> = (null : go.Slice<go.GoString>);
    public var _curStart : go.GoInt = 0;
    public var _curEnd : go.GoInt = 0;
    public var _i : go.GoInt = 0;
    public function new(?_orig:go.GoString, ?_slice:go.Slice<go.GoString>, ?_curStart:go.GoInt, ?_curEnd:go.GoInt, ?_i:go.GoInt) {
        if (_orig != null) this._orig = _orig;
        if (_slice != null) this._slice = _slice;
        if (_curStart != null) this._curStart = _curStart;
        if (_curEnd != null) this._curEnd = _curEnd;
        if (_i != null) this._i = _i;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_orig", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "_slice", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }) }, optional : false }, { name : "_curStart", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "_curEnd", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "_i", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }])));
    public function __copy__() {
        return new T_labelIter(_orig, _slice, _curStart, _curEnd, _i);
    }
}
