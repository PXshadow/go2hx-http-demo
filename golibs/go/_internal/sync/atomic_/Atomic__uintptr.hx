package go._internal.sync.atomic_;
@:structInit @:using(go._internal.sync.atomic_.Atomic__uintptr_static_extension.Uintptr_static_extension) @:using(go._internal.sync.atomic_.Atomic__uintptr_static_extension.Uintptr_static_extension) class Uintptr {
    @:optional
    public var __0 : go._internal.sync.atomic_.Atomic__t_nocopy.T_noCopy = ({} : go._internal.sync.atomic_.Atomic__t_nocopy.T_noCopy);
    public var _v : go.GoUIntptr = new go.GoUIntptr(0);
    public function new(?__0:go._internal.sync.atomic_.Atomic__t_nocopy.T_noCopy, ?_v:go.GoUIntptr) {
        if (__0 != null) this.__0 = __0;
        if (_v != null) this._v = _v;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "__0", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotatomic_dotatomic__t_nocopydott_nocopy.__type__godot_internaldotsyncdotatomic_dotAtomic__t_nocopydotT_noCopy }, optional : false }, { name : "_v", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uintptr_kind) }, optional : false }])));
    public function __copy__() {
        return new Uintptr(__0, _v);
    }
}
