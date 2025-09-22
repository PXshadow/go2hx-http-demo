package go._internal.internal.fmtsort;
import go._internal.sort.Sort;
import go._internal.reflect.Reflect;
function _compare(_aVal:go._internal.reflect.Reflect_value.Value, _bVal:go._internal.reflect.Reflect_value.Value):go.GoInt {
        var __tv0 = (_aVal.type() : go._internal.reflect.Reflect_type_.Type_), __tv1 = (_bVal.type() : go._internal.reflect.Reflect_type_.Type_);
var _bType = __tv1, _aType = __tv0;
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/fmtsort/sort.go#L80"
        if (!((_aType.string() : String) == (_bType.string() : String))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/internal/fmtsort/sort.go#L81"
            return (-1 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/fmtsort/sort.go#L83"
        {
            final __value__ = _aVal.kind();
            if (__value__ == ((2u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((3u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((4u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((5u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((6u32 : go._internal.reflect.Reflect_kind.Kind))) {
                var __tv0 = (_aVal.int_() : go.GoInt64), __tv1 = (_bVal.int_() : go.GoInt64);
var _b = __tv1, _a = __tv0;
                //"file:///C:/Users/conta/.go/go1.21.3/src/internal/fmtsort/sort.go#L86"
                if ((_a < _b : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/internal/fmtsort/sort.go#L88"
                    return (-1 : go.GoInt);
                } else if ((_a > _b : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/internal/fmtsort/sort.go#L90"
                    return (1 : go.GoInt);
                } else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/internal/fmtsort/sort.go#L92"
                    return (0 : go.GoInt);
                };
            } else if (__value__ == ((7u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((8u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((9u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((10u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((11u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((12u32 : go._internal.reflect.Reflect_kind.Kind))) {
                var __tv0 = (_aVal.uint() : go.GoUInt64), __tv1 = (_bVal.uint() : go.GoUInt64);
var _b = __tv1, _a = __tv0;
                //"file:///C:/Users/conta/.go/go1.21.3/src/internal/fmtsort/sort.go#L96"
                if ((_a < _b : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/internal/fmtsort/sort.go#L98"
                    return (-1 : go.GoInt);
                } else if ((_a > _b : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/internal/fmtsort/sort.go#L100"
                    return (1 : go.GoInt);
                } else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/internal/fmtsort/sort.go#L102"
                    return (0 : go.GoInt);
                };
            } else if (__value__ == ((24u32 : go._internal.reflect.Reflect_kind.Kind))) {
                var __tv0 = ((_aVal.string() : go.GoString)?.__copy__() : go.GoString), __tv1 = ((_bVal.string() : go.GoString)?.__copy__() : go.GoString);
var _b = __tv1, _a = __tv0;
                //"file:///C:/Users/conta/.go/go1.21.3/src/internal/fmtsort/sort.go#L106"
                if ((_a < _b : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/internal/fmtsort/sort.go#L108"
                    return (-1 : go.GoInt);
                } else if ((_a > _b : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/internal/fmtsort/sort.go#L110"
                    return (1 : go.GoInt);
                } else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/internal/fmtsort/sort.go#L112"
                    return (0 : go.GoInt);
                };
            } else if (__value__ == ((13u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((14u32 : go._internal.reflect.Reflect_kind.Kind))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/internal/fmtsort/sort.go#L115"
                return go._internal.internal.fmtsort.Fmtsort__floatcompare._floatCompare(_aVal.float_(), _bVal.float_());
            } else if (__value__ == ((15u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((16u32 : go._internal.reflect.Reflect_kind.Kind))) {
                var __tv0 = (_aVal.complex() : go.GoComplex128), __tv1 = (_bVal.complex() : go.GoComplex128);
var _b = __tv1, _a = __tv0;
                //"file:///C:/Users/conta/.go/go1.21.3/src/internal/fmtsort/sort.go#L118"
                {
                    var _c = (go._internal.internal.fmtsort.Fmtsort__floatcompare._floatCompare((_a : go.GoComplex128).real, (_b : go.GoComplex128).real) : go.GoInt);
                    if (_c != ((0 : go.GoInt))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/fmtsort/sort.go#L119"
                        return _c;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/internal/fmtsort/sort.go#L121"
                return go._internal.internal.fmtsort.Fmtsort__floatcompare._floatCompare((_a : go.GoComplex128).imag, (_b : go.GoComplex128).imag);
            } else if (__value__ == ((1u32 : go._internal.reflect.Reflect_kind.Kind))) {
                var __tv0 = (_aVal.bool_() : Bool), __tv1 = (_bVal.bool_() : Bool);
var _b = __tv1, _a = __tv0;
                //"file:///C:/Users/conta/.go/go1.21.3/src/internal/fmtsort/sort.go#L124"
                if (_a == (_b)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/internal/fmtsort/sort.go#L126"
                    return (0 : go.GoInt);
                } else if (_a) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/internal/fmtsort/sort.go#L128"
                    return (1 : go.GoInt);
                } else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/internal/fmtsort/sort.go#L130"
                    return (-1 : go.GoInt);
                };
            } else if (__value__ == ((22u32 : go._internal.reflect.Reflect_kind.Kind)) || __value__ == ((26u32 : go._internal.reflect.Reflect_kind.Kind))) {
                var __tv0 = (_aVal.pointer() : go.GoUIntptr), __tv1 = (_bVal.pointer() : go.GoUIntptr);
var _b = __tv1, _a = __tv0;
                //"file:///C:/Users/conta/.go/go1.21.3/src/internal/fmtsort/sort.go#L134"
                if ((_a < _b : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/internal/fmtsort/sort.go#L136"
                    return (-1 : go.GoInt);
                } else if ((_a > _b : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/internal/fmtsort/sort.go#L138"
                    return (1 : go.GoInt);
                } else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/internal/fmtsort/sort.go#L140"
                    return (0 : go.GoInt);
                };
            } else if (__value__ == ((18u32 : go._internal.reflect.Reflect_kind.Kind))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/internal/fmtsort/sort.go#L143"
                {
                    var __tmp__ = go._internal.internal.fmtsort.Fmtsort__nilcompare._nilCompare(_aVal?.__copy__(), _bVal?.__copy__()), _c:go.GoInt = __tmp__._0, _ok:Bool = __tmp__._1;
                    if (_ok) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/fmtsort/sort.go#L144"
                        return _c;
                    };
                };
                var __tv0 = (_aVal.pointer() : go.GoUIntptr), __tv1 = (_bVal.pointer() : go.GoUIntptr);
var _bp = __tv1, _ap = __tv0;
                //"file:///C:/Users/conta/.go/go1.21.3/src/internal/fmtsort/sort.go#L147"
                if ((_ap < _bp : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/internal/fmtsort/sort.go#L149"
                    return (-1 : go.GoInt);
                } else if ((_ap > _bp : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/internal/fmtsort/sort.go#L151"
                    return (1 : go.GoInt);
                } else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/internal/fmtsort/sort.go#L153"
                    return (0 : go.GoInt);
                };
            } else if (__value__ == ((25u32 : go._internal.reflect.Reflect_kind.Kind))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/internal/fmtsort/sort.go#L156"
                {
                    var _i = (0 : go.GoInt);
                    while ((_i < _aVal.numField() : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/fmtsort/sort.go#L157"
                        {
                            var _c = (go._internal.internal.fmtsort.Fmtsort__compare._compare(_aVal.field(_i).__copy__(), _bVal.field(_i).__copy__()) : go.GoInt);
                            if (_c != ((0 : go.GoInt))) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/internal/fmtsort/sort.go#L158"
                                return _c;
                            };
                        };
                        _i++;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/internal/fmtsort/sort.go#L161"
                return (0 : go.GoInt);
            } else if (__value__ == ((17u32 : go._internal.reflect.Reflect_kind.Kind))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/internal/fmtsort/sort.go#L163"
                {
                    var _i = (0 : go.GoInt);
                    while ((_i < _aVal.len() : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/fmtsort/sort.go#L164"
                        {
                            var _c = (go._internal.internal.fmtsort.Fmtsort__compare._compare(_aVal.index(_i).__copy__(), _bVal.index(_i).__copy__()) : go.GoInt);
                            if (_c != ((0 : go.GoInt))) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/internal/fmtsort/sort.go#L165"
                                return _c;
                            };
                        };
                        _i++;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/internal/fmtsort/sort.go#L168"
                return (0 : go.GoInt);
            } else if (__value__ == ((20u32 : go._internal.reflect.Reflect_kind.Kind))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/internal/fmtsort/sort.go#L170"
                {
                    var __tmp__ = go._internal.internal.fmtsort.Fmtsort__nilcompare._nilCompare(_aVal?.__copy__(), _bVal?.__copy__()), _c:go.GoInt = __tmp__._0, _ok:Bool = __tmp__._1;
                    if (_ok) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/fmtsort/sort.go#L171"
                        return _c;
                    };
                };
                var _c = (go._internal.internal.fmtsort.Fmtsort__compare._compare(go._internal.reflect.Reflect_valueof.valueOf(({
                    final __t__ = _aVal.elem().type();
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotreflectdotreflect_type_dottype_.__type__godot_internaldotreflectdotReflect_type_dotType_)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }))?.__copy__(), go._internal.reflect.Reflect_valueof.valueOf(({
                    final __t__ = _bVal.elem().type();
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotreflectdotreflect_type_dottype_.__type__godot_internaldotreflectdotReflect_type_dotType_)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }))?.__copy__()) : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/internal/fmtsort/sort.go#L174"
                if (_c != ((0 : go.GoInt))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/internal/fmtsort/sort.go#L175"
                    return _c;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/internal/fmtsort/sort.go#L177"
                return go._internal.internal.fmtsort.Fmtsort__compare._compare(_aVal.elem()?.__copy__(), _bVal.elem()?.__copy__());
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/internal/fmtsort/sort.go#L180"
                throw new go.AnyInterface((("bad type in compare: " : go.GoString) + (_aType.string() : go.GoString)?.__copy__() : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
            };
        };
    }
