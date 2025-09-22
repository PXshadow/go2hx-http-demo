package go._internal.io;
import go._internal.errors.Errors;
function readAtLeast(_r:go._internal.io.Io_reader.Reader, _buf:go.Slice<go.GoUInt8>, _min:go.GoInt):{ var _0 : go.GoInt; var _1 : go.Error; } {
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L330"
        if (((_buf.length) < _min : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L331"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : go._internal.io.Io_errshortbuffer.errShortBuffer };
                _n = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L333"
        while (((_n < _min : Bool) && (_err == null) : Bool)) {
            var _nn:go.GoInt = (0 : go.GoInt);
            {
                var __tmp__ = _r.read((_buf.__slice__(_n) : go.Slice<go.GoUInt8>));
                _nn = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
            _n = (_n + (_nn) : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L338"
        if ((_n >= _min : Bool)) {
            _err = (null : go.Error);
        } else if (((_n > (0 : go.GoInt) : Bool) && (({
            final __t__ = _err;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        }) == ({
            final __t__ = go._internal.io.Io_eof.eOF;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        })) : Bool)) {
            _err = go._internal.io.Io_errunexpectedeof.errUnexpectedEOF;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L343"
        return { _0 : _n, _1 : _err };
    }
