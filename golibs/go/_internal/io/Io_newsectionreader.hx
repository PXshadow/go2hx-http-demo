package go._internal.io;
import go._internal.errors.Errors;
function newSectionReader(_r:go._internal.io.Io_readerat.ReaderAt, _off:go.GoInt64, _n:go.GoInt64):go.Ref<go._internal.io.Io_sectionreader.SectionReader> {
        var _remaining:go.GoInt64 = (0 : go.GoInt64);
        {};
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L490"
        if ((_off <= ((9223372036854775807i64 : go.GoInt64) - _n : go.GoInt64) : Bool)) {
            _remaining = (_n + _off : go.GoInt64);
        } else {
            _remaining = (9223372036854775807i64 : go.GoInt64);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L497"
        return (go.Go.setRef((new go._internal.io.Io_sectionreader.SectionReader(_r, _off, _off, _remaining) : go._internal.io.Io_sectionreader.SectionReader), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_sectionreaderdotsectionreader.__type__godot_internaldotiodotIo_sectionreaderdotSectionReader })) : go.Ref<go._internal.io.Io_sectionreader.SectionReader>);
    }
