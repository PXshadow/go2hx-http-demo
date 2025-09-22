package _internal.golangdotorg.x.net.http2.hpack;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
@:structInit @:using(_internal.golangdotorg.x.net.http2.hpack.Hpack_t_headerfieldtable_static_extension.T_headerFieldTable_static_extension) @:using(_internal.golangdotorg.x.net.http2.hpack.Hpack_t_headerfieldtable_static_extension.T_headerFieldTable_static_extension) class T_headerFieldTable {
    public var _ents : go.Slice<_internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField> = (null : go.Slice<_internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField>);
    public var _evictCount : go.GoUInt64 = 0;
    public var _byName : go.GoMap<go.GoString, go.GoUInt64> = (null : go.GoMap<go.GoString, go.GoUInt64>);
    public var _byNameValue : go.GoMap<_internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue, go.GoUInt64> = (({
        final x:go.GoMap.GoObjectMap<_internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue, go.GoUInt64> = null;
        cast x;
    } : go.GoMap<_internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue, go.GoUInt64>));
    public function new(?_ents:go.Slice<_internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField>, ?_evictCount:go.GoUInt64, ?_byName:go.GoMap<go.GoString, go.GoUInt64>, ?_byNameValue:go.GoMap<_internal.golangdotorg.x.net.http2.hpack.Hpack_t_pairnamevalue.T_pairNameValue, go.GoUInt64>) {
        if (_ents != null) this._ents = _ents;
        if (_evictCount != null) this._evictCount = _evictCount;
        if (_byName != null) this._byName = _byName;
        if (_byNameValue != null) this._byNameValue = _byNameValue;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_ents", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdothttp2dothpackdothpack_headerfielddotheaderfield.__type___internaldotgolangdotorgdotxdotnetdothttp2dothpackdotHpack_headerfielddotHeaderField }) }, optional : false }, { name : "_evictCount", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }, optional : false }, { name : "_byName", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.mapType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, { get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }) }, optional : false }, { name : "_byNameValue", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.mapType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdothttp2dothpackdothpack_t_pairnamevaluedott_pairnamevalue.__type___internaldotgolangdotorgdotxdotnetdothttp2dothpackdotHpack_t_pairnamevaluedotT_pairNameValue }, { get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }) }, optional : false }])));
    public function __copy__() {
        return new T_headerFieldTable(_ents, _evictCount, _byName, _byNameValue);
    }
}
