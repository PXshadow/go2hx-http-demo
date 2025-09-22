package go._internal.io;
import go._internal.errors.Errors;
function writeString(_w:go._internal.io.Io_writer.Writer, _s:go.GoString):{ var _0 : go.GoInt; var _1 : go.Error; } {
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L315"
        {
            var __tmp__ = @:castTranslate try {
                { _0 : (go.Go.typeAssert(({
                    final __t__ = _w;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotio_writerdotwriter.__type__godot_internaldotiodotIo_writerdotWriter)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), _internal.gotype.Gotype___type__godot_internaldotiodotio_stringwriterdotstringwriter.__type__godot_internaldotiodotIo_stringwriterdotStringWriter) : go._internal.io.Io_stringwriter.StringWriter), _1 : true };
            } catch(__exception__) {
                { _0 : (null : go._internal.io.Io_stringwriter.StringWriter), _1 : false };
            }, _sw = __tmp__._0, _ok = __tmp__._1;
            if (_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L316"
                return _sw.writeString(_s?.__copy__());
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L318"
        return _w.write((_s : go.Slice<go.GoUInt8>));
    }
