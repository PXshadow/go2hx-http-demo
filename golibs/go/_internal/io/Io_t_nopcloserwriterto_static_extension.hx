package go._internal.io;
import go._internal.errors.Errors;
@:keep @:allow(go._internal.io.Io.T_nopCloserWriterTo_asInterface) class T_nopCloserWriterTo_static_extension {
    @:keep
    @:tdfield
    static public function writeTo( _c:go._internal.io.Io_t_nopcloserwriterto.T_nopCloserWriterTo, _w:go._internal.io.Io_writer.Writer):{ var _0 : go.GoInt64; var _1 : go.Error; } {
        @:recv var _c:go._internal.io.Io_t_nopcloserwriterto.T_nopCloserWriterTo = _c?.__copy__();
        var _n = (0 : go.GoInt64), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L694"
        return ({
            @:explicitConversion final __tmp__ = (go.Go.typeAssert(({
                final __t__ = _c.reader;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotio_readerdotreader.__type__godot_internaldotiodotIo_readerdotReader)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }), _internal.gotype.Gotype___type__godot_internaldotiodotio_writertodotwriterto.__type__godot_internaldotiodotIo_writertodotWriterTo) : go._internal.io.Io_writerto.WriterTo).writeTo(_w);
            { _0 : __tmp__._0, _1 : __tmp__._1 };
        });
    }
    @:keep
    @:tdfield
    static public function close( _:go._internal.io.Io_t_nopcloserwriterto.T_nopCloserWriterTo):go.Error {
        @:recv var _:go._internal.io.Io_t_nopcloserwriterto.T_nopCloserWriterTo = _?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L691"
        return (null : go.Error);
    }
    @:embedded
    @:embeddededffieldsffun
    public static function read( __self__:go._internal.io.Io_t_nopcloserwriterto.T_nopCloserWriterTo, _0:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_5 __self__.read(_0);
}
