package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
function _getStringWriter(_w:go._internal.io.Io_writer.Writer):go._internal.io.Io_stringwriter.StringWriter {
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
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L324"
        if (!_ok) {
            _sw = go.Go.asInterface((new go._internal.strings.Strings_t_stringwriter.T_stringWriter(_w) : go._internal.strings.Strings_t_stringwriter.T_stringWriter), _internal.gotype.Gotype___type__godot_internaldotstringsdotstrings_t_stringwriterdott_stringwriter.__type__godot_internaldotstringsdotStrings_t_stringwriterdotT_stringWriter);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L327"
        return _sw;
    }
