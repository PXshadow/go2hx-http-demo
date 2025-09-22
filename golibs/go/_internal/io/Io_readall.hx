package go._internal.io;
import go._internal.errors.Errors;
function readAll(_r:go._internal.io.Io_reader.Reader):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        var _b = (new go.Slice<go.GoUInt8>((0 : go.GoInt).toBasic(), (512 : go.GoInt)).__setNumber32__() : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L703"
        while (true) {
            var __tmp__ = _r.read((_b.__slice__((_b.length), _b.capacity) : go.Slice<go.GoUInt8>)), _n:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
            _b = (_b.__slice__(0, ((_b.length) + _n : go.GoInt)) : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L706"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L707"
                if (({
                    final __t__ = _err;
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
                    _err = (null : go.Error);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L710"
                return { _0 : _b, _1 : _err };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L713"
            if ((_b.length) == (_b.capacity)) {
                _b = ((_b.__append__((0 : go.GoUInt8)) : go.Slice<go.GoUInt8>).__slice__(0, (_b.length)) : go.Slice<go.GoUInt8>);
            };
        };
    }
