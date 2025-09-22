package _internal.golangdotorg.x.crypto.hkdf;
import go._internal.crypto.hmac.Hmac;
import go._internal.errors.Errors;
@:structInit @:using(_internal.golangdotorg.x.crypto.hkdf.Hkdf_t_hkdf_static_extension.T_hkdf_static_extension) @:using(_internal.golangdotorg.x.crypto.hkdf.Hkdf_t_hkdf_static_extension.T_hkdf_static_extension) class T_hkdf {
    public var _expander : go._internal.hash.Hash_hash.Hash = (null : go._internal.hash.Hash_hash.Hash);
    public var _size : go.GoInt = 0;
    public var _info : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var _counter : go.GoUInt8 = 0;
    public var _prev : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var _buf : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public function new(?_expander:go._internal.hash.Hash_hash.Hash, ?_size:go.GoInt, ?_info:go.Slice<go.GoUInt8>, ?_counter:go.GoUInt8, ?_prev:go.Slice<go.GoUInt8>, ?_buf:go.Slice<go.GoUInt8>) {
        if (_expander != null) this._expander = _expander;
        if (_size != null) this._size = _size;
        if (_info != null) this._info = _info;
        if (_counter != null) this._counter = _counter;
        if (_prev != null) this._prev = _prev;
        if (_buf != null) this._buf = _buf;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_expander", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldothashdothash_hashdothash.__type__godot_internaldothashdotHash_hashdotHash }, optional : false }, { name : "_size", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "_info", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false }, { name : "_counter", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, optional : false }, { name : "_prev", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false }, { name : "_buf", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false }])));
    public function __copy__() {
        return new T_hkdf(_expander, _size, _info, _counter, _prev, _buf);
    }
}
