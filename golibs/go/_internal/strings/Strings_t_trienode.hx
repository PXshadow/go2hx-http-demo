package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
@:structInit @:using(go._internal.strings.Strings_t_trienode_static_extension.T_trieNode_static_extension) @:using(go._internal.strings.Strings_t_trienode_static_extension.T_trieNode_static_extension) class T_trieNode {
    public var _value : go.GoString = "";
    public var _priority : go.GoInt = 0;
    public var _prefix : go.GoString = "";
    public var _next : go.Ref<go._internal.strings.Strings_t_trienode.T_trieNode> = (null : go.Ref<go._internal.strings.Strings_t_trienode.T_trieNode>);
    public var _table : go.Slice<go.Ref<go._internal.strings.Strings_t_trienode.T_trieNode>> = (null : go.Slice<go.Ref<go._internal.strings.Strings_t_trienode.T_trieNode>>);
    public function new(?_value:go.GoString, ?_priority:go.GoInt, ?_prefix:go.GoString, ?_next:go.Ref<go._internal.strings.Strings_t_trienode.T_trieNode>, ?_table:go.Slice<go.Ref<go._internal.strings.Strings_t_trienode.T_trieNode>>) {
        if (_value != null) this._value = _value;
        if (_priority != null) this._priority = _priority;
        if (_prefix != null) this._prefix = _prefix;
        if (_next != null) this._next = _next;
        if (_table != null) this._table = _table;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_value", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "_priority", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "_prefix", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "_next", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstringsdotstrings_t_trienodedott_trienode.__type__godot_internaldotstringsdotStrings_t_trienodedotT_trieNode }) }, optional : false }, { name : "_table", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstringsdotstrings_t_trienodedott_trienode.__type__godot_internaldotstringsdotStrings_t_trienodedotT_trieNode }) }) }, optional : false }])));
    public function __copy__() {
        return new T_trieNode(_value, _priority, _prefix, _next, _table);
    }
}
