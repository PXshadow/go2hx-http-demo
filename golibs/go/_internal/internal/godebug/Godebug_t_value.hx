package go._internal.internal.godebug;
@:structInit @:using(go._internal.internal.godebug.Godebug_t_value_static_extension.T_value_static_extension) @:using(go._internal.internal.godebug.Godebug_t_value_static_extension.T_value_static_extension) class T_value {
    public var _text : go.GoString = "";
    public var _bisect : go.Ref<go._internal.internal.bisect.Bisect_matcher.Matcher> = (null : go.Ref<go._internal.internal.bisect.Bisect_matcher.Matcher>);
    public function new(?_text:go.GoString, ?_bisect:go.Ref<go._internal.internal.bisect.Bisect_matcher.Matcher>) {
        if (_text != null) this._text = _text;
        if (_bisect != null) this._bisect = _bisect;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_text", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "_bisect", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotinternaldotbisectdotbisect_matcherdotmatcher.__type__godot_internaldotinternaldotbisectdotBisect_matcherdotMatcher }) }, optional : false }])));
    public function __copy__() {
        return new T_value(_text, _bisect);
    }
}
