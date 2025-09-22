package _internal.golangdotorg.x.text.unicode.norm;
import _internal.golangdotorg.x.text.transform.Transform;
import go._internal.unicode.utf8.Utf8;
import go._internal.encoding.binary.Binary;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
@:structInit @:using(_internal.golangdotorg.x.text.unicode.norm.Norm_t_sparseblocks_static_extension.T_sparseBlocks_static_extension) @:using(_internal.golangdotorg.x.text.unicode.norm.Norm_t_sparseblocks_static_extension.T_sparseBlocks_static_extension) class T_sparseBlocks {
    public var _values : go.Slice<_internal.golangdotorg.x.text.unicode.norm.Norm_t_valuerange.T_valueRange> = (null : go.Slice<_internal.golangdotorg.x.text.unicode.norm.Norm_t_valuerange.T_valueRange>);
    public var _offset : go.Slice<go.GoUInt16> = (null : go.Slice<go.GoUInt16>);
    public function new(?_values:go.Slice<_internal.golangdotorg.x.text.unicode.norm.Norm_t_valuerange.T_valueRange>, ?_offset:go.Slice<go.GoUInt16>) {
        if (_values != null) this._values = _values;
        if (_offset != null) this._offset = _offset;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_values", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdottextdotunicodedotnormdotnorm_t_valuerangedott_valuerange.__type___internaldotgolangdotorgdotxdottextdotunicodedotnormdotNorm_t_valuerangedotT_valueRange }) }, optional : false }, { name : "_offset", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint16_kind) }) }, optional : false }])));
    public function __copy__() {
        return new T_sparseBlocks(_values, _offset);
    }
}
