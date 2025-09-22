package go._internal.runtime.internal.atomic_;
@:structInit @:using(go._internal.runtime.internal.atomic_.Atomic__pointer__static_extension.Pointer__static_extension) @:using(go._internal.runtime.internal.atomic_.Atomic__pointer__static_extension.Pointer__static_extension) class Pointer_<T_> {
    public var _u : go._internal.runtime.internal.atomic_.Atomic__unsafepointer.UnsafePointer = ({} : go._internal.runtime.internal.atomic_.Atomic__unsafepointer.UnsafePointer);
    public function new(?_u:go._internal.runtime.internal.atomic_.Atomic__unsafepointer.UnsafePointer) {
        if (_u != null) this._u = _u;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_u", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotruntimedotinternaldotatomic_dotatomic__unsafepointerdotunsafepointer.__type__godot_internaldotruntimedotinternaldotatomic_dotAtomic__unsafepointerdotUnsafePointer }, optional : false }])));
    public function __copy__() {
        return new Pointer_<T_>(_u);
    }
}
