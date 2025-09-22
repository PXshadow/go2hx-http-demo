package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function _bitSizeError(_fn:go.GoString, _str:go.GoString, _bitSize:go.GoInt):go.Ref<go._internal.strconv.Strconv_numerror.NumError> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoi.go#L65"
        return (go.Go.setRef((new go._internal.strconv.Strconv_numerror.NumError(_fn?.__copy__(), go._internal.strconv.Strconv__clonestring._cloneString(_str?.__copy__())?.__copy__(), go._internal.errors.Errors_new_.new_((("invalid bit size " : go.GoString) + go._internal.strconv.Strconv_itoa.itoa(_bitSize)?.__copy__() : go.GoString)?.__copy__())) : go._internal.strconv.Strconv_numerror.NumError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstrconvdotstrconv_numerrordotnumerror.__type__godot_internaldotstrconvdotStrconv_numerrordotNumError })) : go.Ref<go._internal.strconv.Strconv_numerror.NumError>);
    }
