package go._internal.internal.fmtsort;
import go._internal.sort.Sort;
import go._internal.reflect.Reflect;
function _floatCompare(_a:go.GoFloat64, _b:go.GoFloat64):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/fmtsort/sort.go#L204"
        if (go._internal.internal.fmtsort.Fmtsort__isnan._isNaN(_a)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/internal/fmtsort/sort.go#L206"
            return (-1 : go.GoInt);
        } else if (go._internal.internal.fmtsort.Fmtsort__isnan._isNaN(_b)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/internal/fmtsort/sort.go#L208"
            return (1 : go.GoInt);
        } else if ((_a < _b : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/internal/fmtsort/sort.go#L210"
            return (-1 : go.GoInt);
        } else if ((_a > _b : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/internal/fmtsort/sort.go#L212"
            return (1 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/fmtsort/sort.go#L214"
        return (0 : go.GoInt);
    }
