package go._internal.compress.flate;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.strconv.Strconv;
import go._internal.bufio.Bufio;
import go._internal.sort.Sort;
function _noEOF(_e:go.Error):go.Error {
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L690"
        if (({
            final __t__ = _e;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        }) == (({
            final __t__ = go._internal.io.Io_eof.eOF;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        }))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L691"
            return go._internal.io.Io_errunexpectedeof.errUnexpectedEOF;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/inflate.go#L693"
        return _e;
    }
