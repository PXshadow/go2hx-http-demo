package go._internal.runtime.internal.atomic_;
@:structInit @:using(go._internal.runtime.internal.atomic_.Atomic__uint32_static_extension.Uint32_static_extension) @:using(go._internal.runtime.internal.atomic_.Atomic__uint32_static_extension.Uint32_static_extension) class Uint32 {
    public var _noCopy : go._internal.runtime.internal.atomic_.Atomic__t_nocopy.T_noCopy = ({} : go._internal.runtime.internal.atomic_.Atomic__t_nocopy.T_noCopy);
    public var _value : go.GoUInt32 = 0;
    public function new(?_noCopy:go._internal.runtime.internal.atomic_.Atomic__t_nocopy.T_noCopy, ?_value:go.GoUInt32) {
        if (_noCopy != null) this._noCopy = _noCopy;
        if (_value != null) this._value = _value;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_noCopy", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotruntimedotinternaldotatomic_dotatomic__t_nocopydott_nocopy.__type__godot_internaldotruntimedotinternaldotatomic_dotAtomic__t_nocopydotT_noCopy }, optional : false }, { name : "_value", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false }])));
    public function __copy__() {
        return new Uint32(_noCopy, _value);
    }
}
