package go._internal.compress.flate;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.strconv.Strconv;
import go._internal.bufio.Bufio;
import go._internal.sort.Sort;
@:structInit @:using(go._internal.compress.flate.Flate_t_literalnode_static_extension.T_literalNode_static_extension) @:using(go._internal.compress.flate.Flate_t_literalnode_static_extension.T_literalNode_static_extension) class T_literalNode {
    public var _literal : go.GoUInt16 = 0;
    public var _freq : go.GoInt32 = 0;
    public function new(?_literal:go.GoUInt16, ?_freq:go.GoInt32) {
        if (_literal != null) this._literal = _literal;
        if (_freq != null) this._freq = _freq;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_literal", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint16_kind) }, optional : false }, { name : "_freq", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int32_kind) }, optional : false }])));
    public function __copy__() {
        return new T_literalNode(_literal, _freq);
    }
}
