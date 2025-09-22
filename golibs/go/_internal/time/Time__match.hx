package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function _match(_s1:go.GoString, _s2:go.GoString):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L372"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_s1.length) : Bool)) {
                var _c1 = (_s1[(_i : go.GoInt)] : go.GoUInt8);
var _c2 = (_s2[(_i : go.GoInt)] : go.GoUInt8);
//"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L375"
                if (_c1 != (_c2)) {
                    _c1 = (_c1 | ((32 : go.GoUInt8)) : go.GoUInt8);
                    _c2 = (_c2 | ((32 : go.GoUInt8)) : go.GoUInt8);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L379"
                    if (((_c1 != (_c2) || (_c1 < (97 : go.GoUInt8) : Bool) : Bool) || (_c1 > (122 : go.GoUInt8) : Bool) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L380"
                        return false;
                    };
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L384"
        return true;
    }
