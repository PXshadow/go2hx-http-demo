package go._internal.sync.atomic_;
@:structInit @:using(go._internal.sync.atomic_.Atomic__uint64_static_extension.Uint64_static_extension) @:using(go._internal.sync.atomic_.Atomic__uint64_static_extension.Uint64_static_extension) class Uint64 {
    @:optional
    public var __0 : go._internal.sync.atomic_.Atomic__t_nocopy.T_noCopy = ({} : go._internal.sync.atomic_.Atomic__t_nocopy.T_noCopy);
    @:optional
    public var __1 : go._internal.sync.atomic_.Atomic__t_align64.T_align64 = ({} : go._internal.sync.atomic_.Atomic__t_align64.T_align64);
    public var _v : go.GoUInt64 = 0;
    public function new(?__0:go._internal.sync.atomic_.Atomic__t_nocopy.T_noCopy, ?__1:go._internal.sync.atomic_.Atomic__t_align64.T_align64, ?_v:go.GoUInt64) {
        if (__0 != null) this.__0 = __0;
        if (__1 != null) this.__1 = __1;
        if (_v != null) this._v = _v;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "__0", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotatomic_dotatomic__t_nocopydott_nocopy.__type__godot_internaldotsyncdotatomic_dotAtomic__t_nocopydotT_noCopy }, optional : false }, { name : "__1", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotatomic_dotatomic__t_align64dott_align64.__type__godot_internaldotsyncdotatomic_dotAtomic__t_align64dotT_align64 }, optional : false }, { name : "_v", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }, optional : false }])));
    public function __copy__() {
        return new Uint64(__0, __1, _v);
    }
}
