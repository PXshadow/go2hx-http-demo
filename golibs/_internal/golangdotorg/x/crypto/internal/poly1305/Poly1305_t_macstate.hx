package _internal.golangdotorg.x.crypto.internal.poly1305;
import go._internal.math.bits.Bits;
import go._internal.crypto.subtle.Subtle;
import go._internal.encoding.binary.Binary;
@:structInit @:using(_internal.golangdotorg.x.crypto.internal.poly1305.Poly1305_t_macstate_static_extension.T_macState_static_extension) @:using(_internal.golangdotorg.x.crypto.internal.poly1305.Poly1305_t_macstate_static_extension.T_macState_static_extension) class T_macState {
    public var _h : go.GoArray<go.GoUInt64> = new go.GoArray<go.GoUInt64>(3, 3).__setNumber64__();
    public var _r : go.GoArray<go.GoUInt64> = new go.GoArray<go.GoUInt64>(2, 2).__setNumber64__();
    public var _s : go.GoArray<go.GoUInt64> = new go.GoArray<go.GoUInt64>(2, 2).__setNumber64__();
    public function new(?_h:go.GoArray<go.GoUInt64>, ?_r:go.GoArray<go.GoUInt64>, ?_s:go.GoArray<go.GoUInt64>) {
        if (_h != null) this._h = _h;
        if (_r != null) this._r = _r;
        if (_s != null) this._s = _s;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_h", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }, 3) }, optional : false }, { name : "_r", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }, 2) }, optional : false }, { name : "_s", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }, 2) }, optional : false }])));
    public function __copy__() {
        return new T_macState(_h, _r, _s);
    }
}
