package go._internal.io;
import go._internal.errors.Errors;
function nopCloser(_r:go._internal.io.Io_reader.Reader):go._internal.io.Io_readcloser.ReadCloser {
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L675"
        {
            var __tmp__ = @:castTranslate try {
                { _0 : (go.Go.typeAssert(({
                    final __t__ = _r;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotio_readerdotreader.__type__godot_internaldotiodotIo_readerdotReader)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), _internal.gotype.Gotype___type__godot_internaldotiodotio_writertodotwriterto.__type__godot_internaldotiodotIo_writertodotWriterTo) : go._internal.io.Io_writerto.WriterTo), _1 : true };
            } catch(__exception__) {
                { _0 : (null : go._internal.io.Io_writerto.WriterTo), _1 : false };
            }, __3 = __tmp__._0, _ok = __tmp__._1;
            if (_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L676"
                return go.Go.asInterface((new go._internal.io.Io_t_nopcloserwriterto.T_nopCloserWriterTo(_r) : go._internal.io.Io_t_nopcloserwriterto.T_nopCloserWriterTo), _internal.gotype.Gotype___type__godot_internaldotiodotio_t_nopcloserwritertodott_nopcloserwriterto.__type__godot_internaldotiodotIo_t_nopcloserwritertodotT_nopCloserWriterTo);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L678"
        return go.Go.asInterface((new go._internal.io.Io_t_nopcloser.T_nopCloser(_r) : go._internal.io.Io_t_nopcloser.T_nopCloser), _internal.gotype.Gotype___type__godot_internaldotiodotio_t_nopcloserdott_nopcloser.__type__godot_internaldotiodotIo_t_nopcloserdotT_nopCloser);
    }
