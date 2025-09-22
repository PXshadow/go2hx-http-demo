package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
private function _parseRFC3339__tp__0(_s:go.Slice<go.GoUInt8>, _local:go.Ref<go._internal.time.Time_location.Location>):{ var _0 : go._internal.time.Time_time.Time; var _1 : Bool; } {
        return { _0 : go._internal.time.Time_now.now(), _1 : true };
    }
overload inline extern function _parseRFC3339(_s:go.Slice<go.GoUInt8>, _local:go.Ref<go._internal.time.Time_location.Location>):{ var _0 : go._internal.time.Time_time.Time; var _1 : Bool; } return _parseRFC3339__tp__0(_s, _local);
private function _parseRFC3339__tp__1(_s:go.GoString, _local:go.Ref<go._internal.time.Time_location.Location>):{ var _0 : go._internal.time.Time_time.Time; var _1 : Bool; } {
        return { _0 : go._internal.time.Time_now.now(), _1 : true };
    }
overload inline extern function _parseRFC3339(_s:go.GoString, _local:go.Ref<go._internal.time.Time_location.Location>):{ var _0 : go._internal.time.Time_time.Time; var _1 : Bool; } return _parseRFC3339__tp__1(_s, _local);
