package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
@:structInit @:using(go._internal.strings.Strings_t_genericreplacer_static_extension.T_genericReplacer_static_extension) @:using(go._internal.strings.Strings_t_genericreplacer_static_extension.T_genericReplacer_static_extension) class T_genericReplacer {
    public var _root : go._internal.strings.Strings_t_trienode.T_trieNode = ({} : go._internal.strings.Strings_t_trienode.T_trieNode);
    public var _tableSize : go.GoInt = 0;
    public var _mapping : go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(256, 256).__setNumber32__();
    public function new(?_root:go._internal.strings.Strings_t_trienode.T_trieNode, ?_tableSize:go.GoInt, ?_mapping:go.GoArray<go.GoUInt8>) {
        if (_root != null) this._root = _root;
        if (_tableSize != null) this._tableSize = _tableSize;
        if (_mapping != null) this._mapping = _mapping;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_root", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotstringsdotstrings_t_trienodedott_trienode.__type__godot_internaldotstringsdotStrings_t_trienodedotT_trieNode }, optional : false }, { name : "_tableSize", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "_mapping", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 256) }, optional : false }])));
    public function __copy__() {
        return new T_genericReplacer(_root, _tableSize, _mapping);
    }
}
