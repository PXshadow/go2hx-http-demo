package go._internal.net.netip;
import go._internal.internal.bytealg.Bytealg;
import go._internal.errors.Errors;
import go._internal.strconv.Strconv;
import go._internal.internal.intern.Intern;
import go._internal.internal.itoa.Itoa;
import go._internal.math.bits.Bits;
@:structInit @:using(go._internal.net.netip.Netip_t_parseaddrerror_static_extension.T_parseAddrError_static_extension) @:using(go._internal.net.netip.Netip_t_parseaddrerror_static_extension.T_parseAddrError_static_extension) class T_parseAddrError {
    public var _in : go.GoString = "";
    public var _msg : go.GoString = "";
    public var _at : go.GoString = "";
    public function new(?_in:go.GoString, ?_msg:go.GoString, ?_at:go.GoString) {
        if (_in != null) this._in = _in;
        if (_msg != null) this._msg = _msg;
        if (_at != null) this._at = _at;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_in", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "_msg", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "_at", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }])));
    public function __copy__() {
        return new T_parseAddrError(_in, _msg, _at);
    }
}
