package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
@:keep @:allow(go._internal.strconv.Strconv.NumError_asInterface) class NumError_static_extension {
    @:keep
    @:tdfield
    static public function unwrap( _e:go.Ref<go._internal.strconv.Strconv_numerror.NumError>):go.Error {
        @:recv var _e:go.Ref<go._internal.strconv.Strconv_numerror.NumError> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoi.go#L34"
        return (@:checkr _e ?? throw "null pointer dereference").err;
    }
    @:keep
    @:tdfield
    static public function error( _e:go.Ref<go._internal.strconv.Strconv_numerror.NumError>):go.GoString {
        @:recv var _e:go.Ref<go._internal.strconv.Strconv_numerror.NumError> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoi.go#L31"
        return ((((((("strconv." : go.GoString) + (@:checkr _e ?? throw "null pointer dereference").func?.__copy__() : go.GoString) + (": " : go.GoString)?.__copy__() : go.GoString) + ("parsing " : go.GoString)?.__copy__() : go.GoString) + go._internal.strconv.Strconv_quote.quote((@:checkr _e ?? throw "null pointer dereference").num?.__copy__())?.__copy__() : go.GoString) + (": " : go.GoString)?.__copy__() : go.GoString) + (@:checkr _e ?? throw "null pointer dereference").err.error()?.__copy__() : go.GoString)?.__copy__();
    }
}
