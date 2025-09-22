package go._internal.compress.flate;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.strconv.Strconv;
import go._internal.bufio.Bufio;
import go._internal.sort.Sort;
@:keep @:allow(go._internal.compress.flate.Flate.Writer_asInterface) class Writer_static_extension {
    @:keep
    @:tdfield
    static public function reset( _w:go.Ref<go._internal.compress.flate.Flate_writer.Writer>, _dst:go._internal.io.Io_writer.Writer):Void {
        @:recv var _w:go.Ref<go._internal.compress.flate.Flate_writer.Writer> = _w;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L737"
        {
            var __tmp__ = @:castTranslate try {
                { _0 : (go.Go.typeAssert(({
                    final __t__ = (@:checkr (@:checkr _w ?? throw "null pointer dereference")._d._w ?? throw "null pointer dereference")._writer;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotio_writerdotwriter.__type__godot_internaldotiodotIo_writerdotWriter)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcompressdotflatedotflate_t_dictwriterdott_dictwriter.__type__godot_internaldotcompressdotflatedotFlate_t_dictwriterdotT_dictWriter })) : go.Ref<go._internal.compress.flate.Flate_t_dictwriter.T_dictWriter>), _1 : true };
            } catch(__exception__) {
                { _0 : (null : go.Ref<go._internal.compress.flate.Flate_t_dictwriter.T_dictWriter>), _1 : false };
            }, _dw = __tmp__._0, _ok = __tmp__._1;
            if (_ok) {
                (@:checkr _dw ?? throw "null pointer dereference")._w = _dst;
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L740"
                (@:checkr _w ?? throw "null pointer dereference")._d._reset(go.Go.asInterface(_dw, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcompressdotflatedotflate_t_dictwriterdott_dictwriter.__type__godot_internaldotcompressdotflatedotFlate_t_dictwriterdotT_dictWriter })));
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L741"
                (@:checkr _w ?? throw "null pointer dereference")._d._fillWindow((@:checkr _w ?? throw "null pointer dereference")._dict);
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L744"
                (@:checkr _w ?? throw "null pointer dereference")._d._reset(_dst);
            };
        };
    }
    @:keep
    @:tdfield
    static public function close( _w:go.Ref<go._internal.compress.flate.Flate_writer.Writer>):go.Error {
        @:recv var _w:go.Ref<go._internal.compress.flate.Flate_writer.Writer> = _w;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L730"
        return (@:checkr _w ?? throw "null pointer dereference")._d._close();
    }
    @:keep
    @:tdfield
    static public function flush( _w:go.Ref<go._internal.compress.flate.Flate_writer.Writer>):go.Error {
        @:recv var _w:go.Ref<go._internal.compress.flate.Flate_writer.Writer> = _w;
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L725"
        return (@:checkr _w ?? throw "null pointer dereference")._d._syncFlush();
    }
    @:keep
    @:tdfield
    static public function write( _w:go.Ref<go._internal.compress.flate.Flate_writer.Writer>, _data:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _w:go.Ref<go._internal.compress.flate.Flate_writer.Writer> = _w;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/compress/flate/deflate.go#L710"
        return (@:checkr _w ?? throw "null pointer dereference")._d._write(_data);
    }
}
