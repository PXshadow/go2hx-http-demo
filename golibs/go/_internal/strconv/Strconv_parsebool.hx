package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function parseBool(_str:go.GoString):{ var _0 : Bool; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atob.go#L11"
        {
            final __value__ = _str;
            if (__value__ == (("1" : go.GoString)) || __value__ == (("t" : go.GoString)) || __value__ == (("T" : go.GoString)) || __value__ == (("true" : go.GoString)) || __value__ == (("TRUE" : go.GoString)) || __value__ == (("True" : go.GoString))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atob.go#L13"
                return { _0 : true, _1 : (null : go.Error) };
            } else if (__value__ == (("0" : go.GoString)) || __value__ == (("f" : go.GoString)) || __value__ == (("F" : go.GoString)) || __value__ == (("false" : go.GoString)) || __value__ == (("FALSE" : go.GoString)) || __value__ == (("False" : go.GoString))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atob.go#L15"
                return { _0 : false, _1 : (null : go.Error) };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atob.go#L17"
        return { _0 : false, _1 : go.Go.asInterface(go._internal.strconv.Strconv__syntaxerror._syntaxError(("ParseBool" : go.GoString), _str?.__copy__()), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstrconvdotstrconv_numerrordotnumerror.__type__godot_internaldotstrconvdotStrconv_numerrordotNumError })) };
    }
