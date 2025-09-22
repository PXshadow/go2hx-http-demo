package go._internal.internal.fmtsort;
import go._internal.sort.Sort;
import go._internal.reflect.Reflect;
function _nilCompare(_aVal:go._internal.reflect.Reflect_value.Value, _bVal:go._internal.reflect.Reflect_value.Value):{ var _0 : go.GoInt; var _1 : Bool; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/fmtsort/sort.go#L190"
        if (_aVal.isNil()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/internal/fmtsort/sort.go#L191"
            if (_bVal.isNil()) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/internal/fmtsort/sort.go#L192"
                return { _0 : (0 : go.GoInt), _1 : true };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/internal/fmtsort/sort.go#L194"
            return { _0 : (-1 : go.GoInt), _1 : true };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/fmtsort/sort.go#L196"
        if (_bVal.isNil()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/internal/fmtsort/sort.go#L197"
            return { _0 : (1 : go.GoInt), _1 : true };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/fmtsort/sort.go#L199"
        return { _0 : (0 : go.GoInt), _1 : false };
    }
