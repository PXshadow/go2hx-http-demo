package go._internal.sync;
@:structInit @:using(go._internal.sync.Sync_t_entry_static_extension.T_entry_static_extension) @:using(go._internal.sync.Sync_t_entry_static_extension.T_entry_static_extension) class T_entry {
    public var _p : go._internal.sync.atomic_.Atomic__pointer_.Pointer_<go.AnyInterface> = ({} : go._internal.sync.atomic_.Atomic__pointer_.Pointer_<go.AnyInterface>);
    public function new(?_p:go._internal.sync.atomic_.Atomic__pointer_.Pointer_<go.AnyInterface>) {
        if (_p != null) this._p = _p;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_p", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotatomic_dotatomic__pointer_dotpointer_.__type__godot_internaldotsyncdotatomic_dotAtomic__pointer_dotPointer_ }, optional : false }])));
    public function __copy__() {
        return new T_entry(_p);
    }
}
