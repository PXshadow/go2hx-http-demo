package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function _findZone(_zones:go.Slice<go._internal.time.Time_t_zone.T_zone>, _name:go.GoString, _offset:go.GoInt, _isDST:Bool):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L355"
        if (_zones != null) for (_i => _z in _zones) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L356"
            if (((_z._name == (_name) && _z._offset == (_offset) : Bool) && (_z._isDST == _isDST) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L357"
                return _i;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L360"
        return (-1 : go.GoInt);
    }
