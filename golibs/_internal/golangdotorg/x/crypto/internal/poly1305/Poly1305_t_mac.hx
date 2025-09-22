package _internal.golangdotorg.x.crypto.internal.poly1305;
import go._internal.math.bits.Bits;
import go._internal.crypto.subtle.Subtle;
import go._internal.encoding.binary.Binary;
@:structInit @:using(_internal.golangdotorg.x.crypto.internal.poly1305.Poly1305_t_mac_static_extension.T_mac_static_extension) @:using(_internal.golangdotorg.x.crypto.internal.poly1305.Poly1305_t_mac_static_extension.T_mac_static_extension) class T_mac {
    @:embedded
    public var _macGeneric : _internal.golangdotorg.x.crypto.internal.poly1305.Poly1305_t_macgeneric.T_macGeneric = ({} : _internal.golangdotorg.x.crypto.internal.poly1305.Poly1305_t_macgeneric.T_macGeneric);
    public function new(?_macGeneric:_internal.golangdotorg.x.crypto.internal.poly1305.Poly1305_t_macgeneric.T_macGeneric) {
        if (_macGeneric != null) this._macGeneric = _macGeneric;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_macGeneric", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotinternaldotpoly1305dotpoly1305_t_macgenericdott_macgeneric.__type___internaldotgolangdotorgdotxdotcryptodotinternaldotpoly1305dotPoly1305_t_macgenericdotT_macGeneric }, optional : false }])));
    public var sum(get, never) : go.Ref<go.GoArray<go.GoUInt8>> -> Void;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_sum():go.Ref<go.GoArray<go.GoUInt8>> -> Void return @:check32 this._macGeneric.sum;
    public var write(get, never) : go.Slice<go.GoUInt8> -> { var _0 : go.GoInt; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_write():go.Slice<go.GoUInt8> -> { var _0 : go.GoInt; var _1 : go.Error; } return @:check32 this._macGeneric.write;
    public function __copy__() {
        return new T_mac(_macGeneric);
    }
}
