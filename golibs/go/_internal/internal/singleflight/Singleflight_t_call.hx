package go._internal.internal.singleflight;
@:structInit @:using(go._internal.internal.singleflight.Singleflight_t_call_static_extension.T_call_static_extension) @:using(go._internal.internal.singleflight.Singleflight_t_call_static_extension.T_call_static_extension) class T_call {
    public var _wg : go._internal.sync.Sync_waitgroup.WaitGroup = ({} : go._internal.sync.Sync_waitgroup.WaitGroup);
    public var _val : go.AnyInterface = (null : go.AnyInterface);
    public var _err : go.Error = (null : go.Error);
    public var _dups : go.GoInt = 0;
    public var _chans : go.Slice<go.Chan<go._internal.internal.singleflight.Singleflight_result.Result>> = (null : go.Slice<go.Chan<go._internal.internal.singleflight.Singleflight_result.Result>>);
    public function new(?_wg:go._internal.sync.Sync_waitgroup.WaitGroup, ?_val:go.AnyInterface, ?_err:go.Error, ?_dups:go.GoInt, ?_chans:go.Slice<go.Chan<go._internal.internal.singleflight.Singleflight_result.Result>>) {
        if (_wg != null) this._wg = _wg;
        if (_val != null) this._val = _val;
        if (_err != null) this._err = _err;
        if (_dups != null) this._dups = _dups;
        if (_chans != null) this._chans = _chans;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_wg", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_waitgroupdotwaitgroup.__type__godot_internaldotsyncdotSync_waitgroupdotWaitGroup }, optional : false }, { name : "_val", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.interfaceType(true, []) }, optional : false }, { name : "_err", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError }, optional : false }, { name : "_dups", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "_chans", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.chanType(0, { get : () -> _internal.gotype.Gotype___type__godot_internaldotinternaldotsingleflightdotsingleflight_resultdotresult.__type__godot_internaldotinternaldotsingleflightdotSingleflight_resultdotResult }) }) }, optional : false }])));
    public function __copy__() {
        return new T_call(_wg, _val, _err, _dups, _chans);
    }
}
