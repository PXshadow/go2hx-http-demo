package _internal.golangdotorg.x.crypto.internal.poly1305;
import go._internal.math.bits.Bits;
import go._internal.crypto.subtle.Subtle;
import go._internal.encoding.binary.Binary;
@:structInit @:using(_internal.golangdotorg.x.crypto.internal.poly1305.Poly1305_t_macgeneric_static_extension.T_macGeneric_static_extension) @:using(_internal.golangdotorg.x.crypto.internal.poly1305.Poly1305_t_macgeneric_static_extension.T_macGeneric_static_extension) class T_macGeneric {
    @:embedded
    public var _macState : _internal.golangdotorg.x.crypto.internal.poly1305.Poly1305_t_macstate.T_macState = ({} : _internal.golangdotorg.x.crypto.internal.poly1305.Poly1305_t_macstate.T_macState);
    public var _buffer : go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(16, 16).__setNumber32__();
    public var _offset : go.GoInt = 0;
    public function new(?_macState:_internal.golangdotorg.x.crypto.internal.poly1305.Poly1305_t_macstate.T_macState, ?_buffer:go.GoArray<go.GoUInt8>, ?_offset:go.GoInt) {
        if (_macState != null) this._macState = _macState;
        if (_buffer != null) this._buffer = _buffer;
        if (_offset != null) this._offset = _offset;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_macState", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotinternaldotpoly1305dotpoly1305_t_macstatedott_macstate.__type___internaldotgolangdotorgdotxdotcryptodotinternaldotpoly1305dotPoly1305_t_macstatedotT_macState }, optional : false }, { name : "_buffer", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 16) }, optional : false }, { name : "_offset", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }])));
    public function __copy__() {
        return new T_macGeneric(_macState, _buffer, _offset);
    }
}
