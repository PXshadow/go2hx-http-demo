package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
@:structInit @:using(go._internal.strings.Strings_t_singlestringreplacer_static_extension.T_singleStringReplacer_static_extension) @:using(go._internal.strings.Strings_t_singlestringreplacer_static_extension.T_singleStringReplacer_static_extension) class T_singleStringReplacer {
    public var _finder : go.Ref<go._internal.strings.Strings_t_stringfinder.T_stringFinder> = (null : go.Ref<go._internal.strings.Strings_t_stringfinder.T_stringFinder>);
    public var _value : go.GoString = "";
    public function new(?_finder:go.Ref<go._internal.strings.Strings_t_stringfinder.T_stringFinder>, ?_value:go.GoString) {
        if (_finder != null) this._finder = _finder;
        if (_value != null) this._value = _value;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_finder", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstringsdotstrings_t_stringfinderdott_stringfinder.__type__godot_internaldotstringsdotStrings_t_stringfinderdotT_stringFinder }) }, optional : false }, { name : "_value", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }])));
    public function __copy__() {
        return new T_singleStringReplacer(_finder, _value);
    }
}
