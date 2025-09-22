package go._internal.internal.bisect;
@:structInit @:using(go._internal.internal.bisect.Bisect_matcher_static_extension.Matcher_static_extension) @:using(go._internal.internal.bisect.Bisect_matcher_static_extension.Matcher_static_extension) class Matcher {
    public var _verbose : Bool = false;
    public var _quiet : Bool = false;
    public var _enable : Bool = false;
    public var _list : go.Slice<go._internal.internal.bisect.Bisect_t_cond.T_cond> = (null : go.Slice<go._internal.internal.bisect.Bisect_t_cond.T_cond>);
    public var _dedup : go._internal.internal.bisect.Bisect_t_atomicpointerdedup.T_atomicPointerDedup = ({} : go._internal.internal.bisect.Bisect_t_atomicpointerdedup.T_atomicPointerDedup);
    public function new(?_verbose:Bool, ?_quiet:Bool, ?_enable:Bool, ?_list:go.Slice<go._internal.internal.bisect.Bisect_t_cond.T_cond>, ?_dedup:go._internal.internal.bisect.Bisect_t_atomicpointerdedup.T_atomicPointerDedup) {
        if (_verbose != null) this._verbose = _verbose;
        if (_quiet != null) this._quiet = _quiet;
        if (_enable != null) this._enable = _enable;
        if (_list != null) this._list = _list;
        if (_dedup != null) this._dedup = _dedup;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_verbose", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }, { name : "_quiet", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }, { name : "_enable", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }, { name : "_list", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotinternaldotbisectdotbisect_t_conddott_cond.__type__godot_internaldotinternaldotbisectdotBisect_t_conddotT_cond }) }, optional : false }, { name : "_dedup", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotinternaldotbisectdotbisect_t_atomicpointerdedupdott_atomicpointerdedup.__type__godot_internaldotinternaldotbisectdotBisect_t_atomicpointerdedupdotT_atomicPointerDedup }, optional : false }])));
    public function __copy__() {
        return new Matcher(_verbose, _quiet, _enable, _list, _dedup);
    }
}
