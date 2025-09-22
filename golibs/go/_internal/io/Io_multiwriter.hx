package go._internal.io;
import go._internal.errors.Errors;
function multiWriter(_writers:haxe.Rest<go._internal.io.Io_writer.Writer>):go._internal.io.Io_writer.Writer {
        var _writers = new go.Slice<go._internal.io.Io_writer.Writer>(_writers.length, 0, ..._writers);
        var _allWriters = (new go.Slice<go._internal.io.Io_writer.Writer>((0 : go.GoInt).toBasic(), (_writers.length)) : go.Slice<go._internal.io.Io_writer.Writer>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/multi.go#L129"
        if (_writers != null) for (__3 => _w in _writers) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/multi.go#L130"
            {
                var __tmp__ = @:castTranslate try {
                    { _0 : (go.Go.typeAssert(({
                        final __t__ = _w;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotio_writerdotwriter.__type__godot_internaldotiodotIo_writerdotWriter)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_t_multiwriterdott_multiwriter.__type__godot_internaldotiodotIo_t_multiwriterdotT_multiWriter })) : go.Ref<go._internal.io.Io_t_multiwriter.T_multiWriter>), _1 : true };
                } catch(__exception__) {
                    { _0 : (null : go.Ref<go._internal.io.Io_t_multiwriter.T_multiWriter>), _1 : false };
                }, _mw = __tmp__._0, _ok = __tmp__._1;
                if (_ok) {
                    _allWriters = (_allWriters.__append__(...((@:checkr _mw ?? throw "null pointer dereference")._writers : Array<go._internal.io.Io_writer.Writer>)) : go.Slice<go._internal.io.Io_writer.Writer>);
                } else {
                    _allWriters = (_allWriters.__append__(_w) : go.Slice<go._internal.io.Io_writer.Writer>);
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/multi.go#L136"
        return go.Go.asInterface((go.Go.setRef((new go._internal.io.Io_t_multiwriter.T_multiWriter(_allWriters) : go._internal.io.Io_t_multiwriter.T_multiWriter), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_t_multiwriterdott_multiwriter.__type__godot_internaldotiodotIo_t_multiwriterdotT_multiWriter })) : go.Ref<go._internal.io.Io_t_multiwriter.T_multiWriter>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_t_multiwriterdott_multiwriter.__type__godot_internaldotiodotIo_t_multiwriterdotT_multiWriter }));
    }
