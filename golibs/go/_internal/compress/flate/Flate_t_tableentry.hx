package go._internal.compress.flate;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.strconv.Strconv;
import go._internal.bufio.Bufio;
import go._internal.sort.Sort;
@:structInit @:using(go._internal.compress.flate.Flate_t_tableentry_static_extension.T_tableEntry_static_extension) @:using(go._internal.compress.flate.Flate_t_tableentry_static_extension.T_tableEntry_static_extension) class T_tableEntry {
    public var _val : go.GoUInt32 = 0;
    public var _offset : go.GoInt32 = 0;
    public function new(?_val:go.GoUInt32, ?_offset:go.GoInt32) {
        if (_val != null) this._val = _val;
        if (_offset != null) this._offset = _offset;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_val", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false }, { name : "_offset", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int32_kind) }, optional : false }])));
    public function __copy__() {
        return new T_tableEntry(_val, _offset);
    }
}
