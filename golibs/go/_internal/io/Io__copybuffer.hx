package go._internal.io;
import go._internal.errors.Errors;
function _copyBuffer(_dst:go._internal.io.Io_writer.Writer, _src:go._internal.io.Io_reader.Reader, _buf:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt64; var _1 : go.Error; } {
        var _written = (0 : go.GoInt64), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L411"
        {
            var __tmp__ = @:castTranslate try {
                { _0 : (go.Go.typeAssert(({
                    final __t__ = _src;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotio_readerdotreader.__type__godot_internaldotiodotIo_readerdotReader)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), _internal.gotype.Gotype___type__godot_internaldotiodotio_writertodotwriterto.__type__godot_internaldotiodotIo_writertodotWriterTo) : go._internal.io.Io_writerto.WriterTo), _1 : true };
            } catch(__exception__) {
                { _0 : (null : go._internal.io.Io_writerto.WriterTo), _1 : false };
            }, _wt = __tmp__._0, _ok = __tmp__._1;
            if (_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L412"
                return ({
                    @:explicitConversion final __tmp__ = _wt.writeTo(_dst);
                    { _0 : __tmp__._0, _1 : __tmp__._1 };
                });
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L415"
        {
            var __tmp__ = @:castTranslate try {
                { _0 : (go.Go.typeAssert(({
                    final __t__ = _dst;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotio_writerdotwriter.__type__godot_internaldotiodotIo_writerdotWriter)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), _internal.gotype.Gotype___type__godot_internaldotiodotio_readerfromdotreaderfrom.__type__godot_internaldotiodotIo_readerfromdotReaderFrom) : go._internal.io.Io_readerfrom.ReaderFrom), _1 : true };
            } catch(__exception__) {
                { _0 : (null : go._internal.io.Io_readerfrom.ReaderFrom), _1 : false };
            }, _rt = __tmp__._0, _ok = __tmp__._1;
            if (_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L416"
                return ({
                    @:explicitConversion final __tmp__ = _rt.readFrom(_src);
                    { _0 : __tmp__._0, _1 : __tmp__._1 };
                });
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L418"
        if (_buf == null) {
            var _size = (32768 : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L420"
            {
                var __tmp__ = @:castTranslate try {
                    { _0 : (go.Go.typeAssert(({
                        final __t__ = _src;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotio_readerdotreader.__type__godot_internaldotiodotIo_readerdotReader)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_limitedreaderdotlimitedreader.__type__godot_internaldotiodotIo_limitedreaderdotLimitedReader })) : go.Ref<go._internal.io.Io_limitedreader.LimitedReader>), _1 : true };
                } catch(__exception__) {
                    { _0 : (null : go.Ref<go._internal.io.Io_limitedreader.LimitedReader>), _1 : false };
                }, _l = __tmp__._0, _ok = __tmp__._1;
                if ((_ok && ((_size : go.GoInt64) > (@:checkr _l ?? throw "null pointer dereference").n : Bool) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L421"
                    if (((@:checkr _l ?? throw "null pointer dereference").n < (1i64 : go.GoInt64) : Bool)) {
                        _size = (1 : go.GoInt);
                    } else {
                        _size = ((@:checkr _l ?? throw "null pointer dereference").n : go.GoInt);
                    };
                };
            };
            _buf = (new go.Slice<go.GoUInt8>((_size : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L429"
        while (true) {
            var __tmp__ = _src.read(_buf), _nr:go.GoInt = __tmp__._0, _er:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L431"
            if ((_nr > (0 : go.GoInt) : Bool)) {
                var __tmp__ = _dst.write((_buf.__slice__((0 : go.GoInt), _nr) : go.Slice<go.GoUInt8>)), _nw:go.GoInt = __tmp__._0, _ew:go.Error = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L433"
                if (((_nw < (0 : go.GoInt) : Bool) || (_nr < _nw : Bool) : Bool)) {
                    _nw = (0 : go.GoInt);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L435"
                    if (_ew == null) {
                        _ew = go._internal.io.Io__errinvalidwrite._errInvalidWrite;
                    };
                };
                _written = (_written + ((_nw : go.GoInt64)) : go.GoInt64);
                //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L440"
                if (_ew != null) {
                    _err = _ew;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L442"
                    break;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L444"
                if (_nr != (_nw)) {
                    _err = go._internal.io.Io_errshortwrite.errShortWrite;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L446"
                    break;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L449"
            if (_er != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L450"
                if (({
                    final __t__ = _er;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }) != (({
                    final __t__ = go._internal.io.Io_eof.eOF;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }))) {
                    _err = _er;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L453"
                break;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L456"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt64; var _1 : go.Error; } = { _0 : _written, _1 : _err };
            _written = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
