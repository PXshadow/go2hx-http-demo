package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function appendBool(_dst:go.Slice<go.GoUInt8>, _b:Bool):go.Slice<go.GoUInt8> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atob.go#L31"
        if (_b) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atob.go#L32"
            return (_dst.__append__(...((("true" : go.GoString) : go.GoString) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atob.go#L34"
        return (_dst.__append__(...((("false" : go.GoString) : go.GoString) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
    }
