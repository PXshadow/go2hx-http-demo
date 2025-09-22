package go._internal.crypto.cipher;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.alias.Alias;
import go._internal.crypto.subtle.Subtle;
import go._internal.io.Io;
@:structInit @:using(go._internal.crypto.cipher.Cipher_t_gcmfieldelement_static_extension.T_gcmFieldElement_static_extension) @:using(go._internal.crypto.cipher.Cipher_t_gcmfieldelement_static_extension.T_gcmFieldElement_static_extension) class T_gcmFieldElement {
    public var _low : go.GoUInt64 = 0;
    public var _high : go.GoUInt64 = 0;
    public function new(?_low:go.GoUInt64, ?_high:go.GoUInt64) {
        if (_low != null) this._low = _low;
        if (_high != null) this._high = _high;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_low", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }, optional : false }, { name : "_high", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }, optional : false }])));
    public function __copy__() {
        return new T_gcmFieldElement(_low, _high);
    }
}
