package go._internal.encoding.binary;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.math.Math;
import go._internal.reflect.Reflect;
function _sizeof(_t:go._internal.reflect.Reflect_type_.Type_):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L503"
        {
            final __value__ = _t.kind();
            if (__value__ == ((17u32 : go._internal.reflect.Reflect_kind.Kind))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L505"
                {
                    var _s = (go._internal.encoding.binary.Binary__sizeof._sizeof(_t.elem()) : go.GoInt);
                    if ((_s >= (0 : go.GoInt) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L506"
                        return (_s * _t.len() : go.GoInt);
                    };
                };
            } else if (__value__ == ((25u32 : go._internal.reflect.Reflect_kind.Kind))) {
                var _sum = (0 : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L511"
                {
                    var __tv0 = (0 : go.GoInt), __tv1 = (_t.numField() : go.GoInt);
var _n = __tv1, _i = __tv0;
                    while ((_i < _n : Bool)) {
                        var _s = (go._internal.encoding.binary.Binary__sizeof._sizeof(_t.field(_i).type) : go.GoInt);
//"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L513"
                        if ((_s < (0 : go.GoInt) : Bool)) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L514"
                            return (-1 : go.GoInt);
                        };
_sum = (_sum + (_s) : go.GoInt);
                        _i++;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L518"
                return _sum;
            } else if (__value__ == ((1u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((8u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((9u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((10u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((11u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((3u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((4u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((5u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((6u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((13u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((14u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((15u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((16u32 : go._internal.reflect.Reflect_kind.Kind))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L524"
                return (_t.size() : go.GoInt);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/binary.go#L527"
        return (-1 : go.GoInt);
    }
