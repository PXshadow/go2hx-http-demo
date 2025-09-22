package go._internal.crypto.des;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.alias.Alias;
import go._internal.strconv.Strconv;
@:structInit @:using(go._internal.crypto.des.Des_t_descipher_static_extension.T_desCipher_static_extension) @:using(go._internal.crypto.des.Des_t_descipher_static_extension.T_desCipher_static_extension) class T_desCipher {
    public var _subkeys : go.GoArray<go.GoUInt64> = new go.GoArray<go.GoUInt64>(16, 16).__setNumber64__();
    public function new(?_subkeys:go.GoArray<go.GoUInt64>) {
        if (_subkeys != null) this._subkeys = _subkeys;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_subkeys", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }, 16) }, optional : false }])));
    public function __copy__() {
        return new T_desCipher(_subkeys);
    }
}
