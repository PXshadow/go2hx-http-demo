package go._internal.crypto.hmac;
import go._internal.crypto.internal.boring.Boring;
import go._internal.crypto.subtle.Subtle;
@:structInit @:using(go._internal.crypto.hmac.Hmac_t_hmac_static_extension.T_hmac_static_extension) @:using(go._internal.crypto.hmac.Hmac_t_hmac_static_extension.T_hmac_static_extension) class T_hmac {
    public var _opad : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var _ipad : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var _outer : go._internal.hash.Hash_hash.Hash = (null : go._internal.hash.Hash_hash.Hash);
    public var _inner : go._internal.hash.Hash_hash.Hash = (null : go._internal.hash.Hash_hash.Hash);
    public var _marshaled : Bool = false;
    public function new(?_opad:go.Slice<go.GoUInt8>, ?_ipad:go.Slice<go.GoUInt8>, ?_outer:go._internal.hash.Hash_hash.Hash, ?_inner:go._internal.hash.Hash_hash.Hash, ?_marshaled:Bool) {
        if (_opad != null) this._opad = _opad;
        if (_ipad != null) this._ipad = _ipad;
        if (_outer != null) this._outer = _outer;
        if (_inner != null) this._inner = _inner;
        if (_marshaled != null) this._marshaled = _marshaled;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_opad", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false }, { name : "_ipad", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false }, { name : "_outer", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldothashdothash_hashdothash.__type__godot_internaldothashdotHash_hashdotHash }, optional : false }, { name : "_inner", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldothashdothash_hashdothash.__type__godot_internaldothashdotHash_hashdotHash }, optional : false }, { name : "_marshaled", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }])));
    public function __copy__() {
        return new T_hmac(_opad, _ipad, _outer, _inner, _marshaled);
    }
}
