package go._internal.compress.flate;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.strconv.Strconv;
import go._internal.bufio.Bufio;
import go._internal.sort.Sort;
@:structInit @:using(go._internal.compress.flate.Flate_writer_static_extension.Writer_static_extension) @:using(go._internal.compress.flate.Flate_writer_static_extension.Writer_static_extension) class Writer {
    public var _d : go._internal.compress.flate.Flate_t_compressor.T_compressor = ({} : go._internal.compress.flate.Flate_t_compressor.T_compressor);
    public var _dict : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public function new(?_d:go._internal.compress.flate.Flate_t_compressor.T_compressor, ?_dict:go.Slice<go.GoUInt8>) {
        if (_d != null) this._d = _d;
        if (_dict != null) this._dict = _dict;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_d", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcompressdotflatedotflate_t_compressordott_compressor.__type__godot_internaldotcompressdotflatedotFlate_t_compressordotT_compressor }, optional : false }, { name : "_dict", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false }])));
    public function __copy__() {
        return new Writer(_d, _dict);
    }
}
