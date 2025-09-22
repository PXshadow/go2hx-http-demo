package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function _small(_i:go.GoInt):go.GoString {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/itoa.go#L60"
        if ((_i < (10 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/itoa.go#L61"
            return (("0123456789abcdefghijklmnopqrstuvwxyz" : go.GoString).__slice__(_i, (_i + (1 : go.GoInt) : go.GoInt)) : go.GoString)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/itoa.go#L63"
        return (("00010203040506070809101112131415161718192021222324252627282930313233343536373839404142434445464748495051525354555657585960616263646566676869707172737475767778798081828384858687888990919293949596979899" : go.GoString).__slice__((_i * (2 : go.GoInt) : go.GoInt), ((_i * (2 : go.GoInt) : go.GoInt) + (2 : go.GoInt) : go.GoInt)) : go.GoString)?.__copy__();
    }
