package go._internal.crypto.rc4;
import go._internal.crypto.internal.alias.Alias;
import go._internal.strconv.Strconv;
@:structInit @:using(go._internal.crypto.rc4.Rc4_cipher_static_extension.Cipher_static_extension) @:using(go._internal.crypto.rc4.Rc4_cipher_static_extension.Cipher_static_extension) class Cipher {
    public var _s : go.GoArray<go.GoUInt32> = new go.GoArray<go.GoUInt32>(256, 256).__setNumber32__();
    public var _i : go.GoUInt8 = 0;
    public var _j : go.GoUInt8 = 0;
    public function new(?_s:go.GoArray<go.GoUInt32>, ?_i:go.GoUInt8, ?_j:go.GoUInt8) {
        if (_s != null) this._s = _s;
        if (_i != null) this._i = _i;
        if (_j != null) this._j = _j;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_s", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, 256) }, optional : false }, { name : "_i", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, optional : false }, { name : "_j", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, optional : false }])));
    public function __copy__() {
        return new Cipher(_s, _i, _j);
    }
}
