package go._internal.compress.flate;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.strconv.Strconv;
import go._internal.bufio.Bufio;
import go._internal.sort.Sort;
@:structInit @:using(go._internal.compress.flate.Flate_t_deflatefast_static_extension.T_deflateFast_static_extension) @:using(go._internal.compress.flate.Flate_t_deflatefast_static_extension.T_deflateFast_static_extension) class T_deflateFast {
    public var _table : go.GoArray<go._internal.compress.flate.Flate_t_tableentry.T_tableEntry> = new go.GoArray<go._internal.compress.flate.Flate_t_tableentry.T_tableEntry>(16384, 16384, ...[for (i in 0 ... (16384 > 16384 ? 16384 : 16384 : go.GoInt).toBasic()) ({} : go._internal.compress.flate.Flate_t_tableentry.T_tableEntry)]);
    public var _prev : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var _cur : go.GoInt32 = 0;
    public function new(?_table:go.GoArray<go._internal.compress.flate.Flate_t_tableentry.T_tableEntry>, ?_prev:go.Slice<go.GoUInt8>, ?_cur:go.GoInt32) {
        if (_table != null) this._table = _table;
        if (_prev != null) this._prev = _prev;
        if (_cur != null) this._cur = _cur;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_table", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcompressdotflatedotflate_t_tableentrydott_tableentry.__type__godot_internaldotcompressdotflatedotFlate_t_tableentrydotT_tableEntry }, 16384) }, optional : false }, { name : "_prev", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false }, { name : "_cur", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int32_kind) }, optional : false }])));
    public function __copy__() {
        return new T_deflateFast(_table, _prev, _cur);
    }
}
