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
function _intFromArg(_a:go.Slice<go.AnyInterface>, _argNum:go.GoInt):{ var _0 : go.GoInt; var _1 : Bool; var _2 : go.GoInt; } {
        var _num = (0 : go.GoInt), _isInt = false, _newArgNum = (0 : go.GoInt);
        _newArgNum = _argNum;
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L938"
        if ((_argNum < (_a.length) : Bool)) {
            {
                var __tmp__ = @:castTranslate try {
                    { _0 : (go.Go.typeAssert(_a[(_argNum : go.GoInt)], go._internal.internal.reflect.GoType.basic(int_kind)) : go.GoInt), _1 : true };
                } catch(__exception__) {
                    { _0 : (0 : go.GoInt), _1 : false };
                };
                _num = @:tmpset0 __tmp__._0;
                _isInt = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L940"
            if (!_isInt) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L942"
                {
                    var _v = (go._internal.reflect.Reflect_valueof.valueOf(_a[(_argNum : go.GoInt)])?.__copy__() : go._internal.reflect.Reflect_value.Value);
                    {
                        final __value__ = _v.kind();
                        if (__value__ == ((2u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((3u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((4u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((5u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((6u32 : go._internal.reflect.Reflect_kind.Kind))) {
                            var _n = (_v.int_() : go.GoInt64);
                            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L945"
                            if (((_n : go.GoInt) : go.GoInt64) == (_n)) {
                                _num = (_n : go.GoInt);
                                _isInt = true;
                            };
                        } else if (__value__ == ((7u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((8u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((9u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((10u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((11u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((12u32 : go._internal.reflect.Reflect_kind.Kind))) {
                            var _n = (_v.uint() : go.GoUInt64);
                            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L951"
                            if ((((_n : go.GoInt64) >= (0i64 : go.GoInt64) : Bool) && (((_n : go.GoInt) : go.GoUInt64) == _n) : Bool)) {
                                _num = (_n : go.GoInt);
                                _isInt = true;
                            };
                        } else {};
                    };
                };
            };
            _newArgNum = (_argNum + (1 : go.GoInt) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L960"
            if (go._internal.fmt.Fmt__toolarge._tooLarge(_num)) {
                _num = (0 : go.GoInt);
                _isInt = false;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L965"
        return { _0 : _num, _1 : _isInt, _2 : _newArgNum };
    }
