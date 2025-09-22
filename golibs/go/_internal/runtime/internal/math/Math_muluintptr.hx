package go._internal.runtime.internal.math;
function mulUintptr(_a:go.GoUIntptr, _b:go.GoUIntptr):{ var _0 : go.GoUIntptr; var _1 : Bool; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/math/math.go#L14"
        if ((((_a | _b : go.GoUIntptr) < (new go.GoUIntptr(65536) : go.GoUIntptr) : Bool) || (_a == (new go.GoUIntptr(0) : go.GoUIntptr)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/math/math.go#L15"
            return { _0 : (_a * _b : go.GoUIntptr), _1 : false };
        };
        var _overflow = (_b > ((new go.GoUIntptr(4294967295) : go.GoUIntptr) / _a : go.GoUIntptr) : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/math/math.go#L18"
        return { _0 : (_a * _b : go.GoUIntptr), _1 : _overflow };
    }
