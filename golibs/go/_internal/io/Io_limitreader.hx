package go._internal.io;
import go._internal.errors.Errors;
function limitReader(_r:go._internal.io.Io_reader.Reader, _n:go.GoInt64):go._internal.io.Io_reader.Reader {
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L462"
        return go.Go.asInterface((go.Go.setRef((new go._internal.io.Io_limitedreader.LimitedReader(_r, _n) : go._internal.io.Io_limitedreader.LimitedReader), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_limitedreaderdotlimitedreader.__type__godot_internaldotiodotIo_limitedreaderdotLimitedReader })) : go.Ref<go._internal.io.Io_limitedreader.LimitedReader>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_limitedreaderdotlimitedreader.__type__godot_internaldotiodotIo_limitedreaderdotLimitedReader }));
    }
