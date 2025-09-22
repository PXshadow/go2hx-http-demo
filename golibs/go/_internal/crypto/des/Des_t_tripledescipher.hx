package go._internal.crypto.des;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.alias.Alias;
import go._internal.strconv.Strconv;
@:structInit @:using(go._internal.crypto.des.Des_t_tripledescipher_static_extension.T_tripleDESCipher_static_extension) @:using(go._internal.crypto.des.Des_t_tripledescipher_static_extension.T_tripleDESCipher_static_extension) class T_tripleDESCipher {
    public var _cipher1 : go._internal.crypto.des.Des_t_descipher.T_desCipher = ({} : go._internal.crypto.des.Des_t_descipher.T_desCipher);
    public var _cipher2 : go._internal.crypto.des.Des_t_descipher.T_desCipher = ({} : go._internal.crypto.des.Des_t_descipher.T_desCipher);
    public var _cipher3 : go._internal.crypto.des.Des_t_descipher.T_desCipher = ({} : go._internal.crypto.des.Des_t_descipher.T_desCipher);
    public function new(?_cipher1:go._internal.crypto.des.Des_t_descipher.T_desCipher, ?_cipher2:go._internal.crypto.des.Des_t_descipher.T_desCipher, ?_cipher3:go._internal.crypto.des.Des_t_descipher.T_desCipher) {
        if (_cipher1 != null) this._cipher1 = _cipher1;
        if (_cipher2 != null) this._cipher2 = _cipher2;
        if (_cipher3 != null) this._cipher3 = _cipher3;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_cipher1", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotdesdotdes_t_descipherdott_descipher.__type__godot_internaldotcryptodotdesdotDes_t_descipherdotT_desCipher }, optional : false }, { name : "_cipher2", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotdesdotdes_t_descipherdott_descipher.__type__godot_internaldotcryptodotdesdotDes_t_descipherdotT_desCipher }, optional : false }, { name : "_cipher3", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotdesdotdes_t_descipherdott_descipher.__type__godot_internaldotcryptodotdesdotDes_t_descipherdotT_desCipher }, optional : false }])));
    public function __copy__() {
        return new T_tripleDESCipher(_cipher1, _cipher2, _cipher3);
    }
}
