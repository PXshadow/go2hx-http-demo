package go._internal.runtime;
@:structInit @:using(go._internal.runtime.Runtime_t_m_static_extension.T_m_static_extension) @:using(go._internal.runtime.Runtime_t_m_static_extension.T_m_static_extension) class T_m {
    @:embedded
    public var _dlogPerM : go._internal.runtime.Runtime_t_dlogperm.T_dlogPerM = ({} : go._internal.runtime.Runtime_t_dlogperm.T_dlogPerM);
    @:embedded
    public var _mOS : go._internal.runtime.Runtime_t_mos.T_mOS = ({} : go._internal.runtime.Runtime_t_mos.T_mOS);
    public function new(?_dlogPerM:go._internal.runtime.Runtime_t_dlogperm.T_dlogPerM, ?_mOS:go._internal.runtime.Runtime_t_mos.T_mOS) {
        if (_dlogPerM != null) this._dlogPerM = _dlogPerM;
        if (_mOS != null) this._mOS = _mOS;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_dlogPerM", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotruntimedotruntime_t_dlogpermdott_dlogperm.__type__godot_internaldotruntimedotRuntime_t_dlogpermdotT_dlogPerM }, optional : false }, { name : "_mOS", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotruntimedotruntime_t_mosdott_mos.__type__godot_internaldotruntimedotRuntime_t_mosdotT_mOS }, optional : false }])));
    public function __copy__() {
        return new T_m(_dlogPerM, _mOS);
    }
}
