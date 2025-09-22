package go._internal.fmt;
import go._internal.errors.Errors;
import go._internal.sort.Sort;
import go._internal.strconv.Strconv;
import go._internal.unicode.utf8.Utf8;
import go._internal.os.Os;
import go._internal.reflect.Reflect;
import go._internal.io.Io;
import go._internal.internal.fmtsort.Fmtsort;
import go._internal.math.Math;
function _getField(_v:go._internal.reflect.Reflect_value.Value, _i:go.GoInt):go._internal.reflect.Reflect_value.Value {
        var _val = (_v.field(_i)?.__copy__() : go._internal.reflect.Reflect_value.Value);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L343"
        if (((_val.kind() == (20u32 : go._internal.reflect.Reflect_kind.Kind)) && !_val.isNil() : Bool)) {
            _val = _val.elem()?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L346"
        return _val?.__copy__();
    }
