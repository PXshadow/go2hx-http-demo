package go._internal.io;
import go._internal.errors.Errors;
function teeReader(_r:go._internal.io.Io_reader.Reader, _w:go._internal.io.Io_writer.Writer):go._internal.io.Io_reader.Reader {
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L611"
        return go.Go.asInterface((go.Go.setRef((new go._internal.io.Io_t_teereader.T_teeReader(_r, _w) : go._internal.io.Io_t_teereader.T_teeReader), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_t_teereaderdott_teereader.__type__godot_internaldotiodotIo_t_teereaderdotT_teeReader })) : go.Ref<go._internal.io.Io_t_teereader.T_teeReader>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_t_teereaderdott_teereader.__type__godot_internaldotiodotIo_t_teereaderdotT_teeReader }));
    }
