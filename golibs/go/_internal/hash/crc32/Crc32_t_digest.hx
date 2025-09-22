package go._internal.hash.crc32;
import go._internal.errors.Errors;
@:structInit @:using(go._internal.hash.crc32.Crc32_t_digest_static_extension.T_digest_static_extension) @:using(go._internal.hash.crc32.Crc32_t_digest_static_extension.T_digest_static_extension) class T_digest {
    public var _crc : go.GoUInt32 = 0;
    public var _tab : go.Ref<go._internal.hash.crc32.Crc32_table.Table> = (null : go.Ref<go._internal.hash.crc32.Crc32_table.Table>);
    public function new(?_crc:go.GoUInt32, ?_tab:go.Ref<go._internal.hash.crc32.Crc32_table.Table>) {
        if (_crc != null) this._crc = _crc;
        if (_tab != null) this._tab = _tab;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_crc", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false }, { name : "_tab", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldothashdotcrc32dotcrc32_tabledottable.__type__godot_internaldothashdotcrc32dotCrc32_tabledotTable }) }, optional : false }])));
    public function __copy__() {
        return new T_digest(_crc, _tab);
    }
}
