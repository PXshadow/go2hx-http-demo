package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function _fixedZone(_name:go.GoString, _offset:go.GoInt):go.Ref<go._internal.time.Time_location.Location> {
        var _l = (go.Go.setRef(({ _name : _name?.__copy__(), _zone : (new go.Slice<go._internal.time.Time_t_zone.T_zone>(1, 1, ...[(new go._internal.time.Time_t_zone.T_zone(_name?.__copy__(), _offset, false) : go._internal.time.Time_t_zone.T_zone)].concat([for (i in 1 ... (1 > 1 ? 1 : 1 : go.GoInt).toBasic()) ({} : go._internal.time.Time_t_zone.T_zone)])) : go.Slice<go._internal.time.Time_t_zone.T_zone>), _tx : (new go.Slice<go._internal.time.Time_t_zonetrans.T_zoneTrans>(1, 1, ...[(new go._internal.time.Time_t_zonetrans.T_zoneTrans((-9223372036854775808i64 : go.GoInt64), (0 : go.GoUInt8), false, false) : go._internal.time.Time_t_zonetrans.T_zoneTrans)].concat([for (i in 1 ... (1 > 1 ? 1 : 1 : go.GoInt).toBasic()) ({} : go._internal.time.Time_t_zonetrans.T_zoneTrans)])) : go.Slice<go._internal.time.Time_t_zonetrans.T_zoneTrans>), _cacheStart : (-9223372036854775808i64 : go.GoInt64), _cacheEnd : (9223372036854775807i64 : go.GoInt64) } : go._internal.time.Time_location.Location), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_locationdotlocation.__type__godot_internaldottimedotTime_locationdotLocation })) : go.Ref<go._internal.time.Time_location.Location>);
        (@:checkr _l ?? throw "null pointer dereference")._cacheZone = (go.Go.setRef((@:checkr _l ?? throw "null pointer dereference")._zone[(0 : go.GoInt)], go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_t_zonedott_zone.__type__godot_internaldottimedotTime_t_zonedotT_zone })) : go.Ref<go._internal.time.Time_t_zone.T_zone>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L135"
        return _l;
    }
