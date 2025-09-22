package _internal.golangdotorg.x.text.transform;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.io.Io;
import go._internal.unicode.utf8.Utf8;
function _grow(_b:go.Slice<go.GoUInt8>, _n:go.GoInt):go.Slice<go.GoUInt8> {
        var _m = (_b.length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L552"
        if ((_m <= (32 : go.GoInt) : Bool)) {
            _m = (64 : go.GoInt);
        } else if ((_m <= (256 : go.GoInt) : Bool)) {
            _m = (_m * ((2 : go.GoInt)) : go.GoInt);
        } else {
            _m = (_m + ((_m >> (1i64 : go.GoUInt64) : go.GoInt)) : go.GoInt);
        };
        var _buf = (new go.Slice<go.GoUInt8>((_m : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L560"
        _buf.__copyTo__((_b.__slice__(0, _n) : go.Slice<go.GoUInt8>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L561"
        return _buf;
    }
