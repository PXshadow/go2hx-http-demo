package go._internal.io;
import go._internal.errors.Errors;
function multiReader(_readers:haxe.Rest<go._internal.io.Io_reader.Reader>):go._internal.io.Io_reader.Reader {
        var _readers = new go.Slice<go._internal.io.Io_reader.Reader>(_readers.length, 0, ..._readers);
        var _r = (new go.Slice<go._internal.io.Io_reader.Reader>((_readers.length : go.GoInt).toBasic(), 0) : go.Slice<go._internal.io.Io_reader.Reader>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/multi.go#L75"
        _r.__copyTo__(_readers);
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/multi.go#L76"
        return go.Go.asInterface((go.Go.setRef((new go._internal.io.Io_t_multireader.T_multiReader(_r) : go._internal.io.Io_t_multireader.T_multiReader), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_t_multireaderdott_multireader.__type__godot_internaldotiodotIo_t_multireaderdotT_multiReader })) : go.Ref<go._internal.io.Io_t_multireader.T_multiReader>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_t_multireaderdott_multireader.__type__godot_internaldotiodotIo_t_multireaderdotT_multiReader }));
    }
