package go._internal.unicode;
@:structInit @:using(go._internal.unicode.Unicode_rangetable_static_extension.RangeTable_static_extension) @:using(go._internal.unicode.Unicode_rangetable_static_extension.RangeTable_static_extension) class RangeTable {
    public var r16 : go.Slice<go._internal.unicode.Unicode_range16.Range16> = (null : go.Slice<go._internal.unicode.Unicode_range16.Range16>);
    public var r32 : go.Slice<go._internal.unicode.Unicode_range32.Range32> = (null : go.Slice<go._internal.unicode.Unicode_range32.Range32>);
    public var latinOffset : go.GoInt = 0;
    public function new(?r16:go.Slice<go._internal.unicode.Unicode_range16.Range16>, ?r32:go.Slice<go._internal.unicode.Unicode_range32.Range32>, ?latinOffset:go.GoInt) {
        if (r16 != null) this.r16 = r16;
        if (r32 != null) this.r32 = r32;
        if (latinOffset != null) this.latinOffset = latinOffset;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "r16", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotunicodedotunicode_range16dotrange16.__type__godot_internaldotunicodedotUnicode_range16dotRange16 }) }, optional : false }, { name : "r32", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotunicodedotunicode_range32dotrange32.__type__godot_internaldotunicodedotUnicode_range32dotRange32 }) }, optional : false }, { name : "latinOffset", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }])));
    public function __copy__() {
        return new RangeTable(r16, r32, latinOffset);
    }
}
