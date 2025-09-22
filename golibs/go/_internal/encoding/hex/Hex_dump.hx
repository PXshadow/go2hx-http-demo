package go._internal.encoding.hex;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
function dump(_data:go.Slice<go.GoUInt8>):go.GoString {
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/hex/hex.go#L129"
        if ((_data.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/hex/hex.go#L130"
            return (go.Go.str() : go.GoString)?.__copy__();
        };
        var _buf:go._internal.strings.Strings_builder.Builder = ({} : go._internal.strings.Strings_builder.Builder);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/hex/hex.go#L137"
        _buf.grow(((((1 : go.GoInt) + (((((_data.length) - (1 : go.GoInt) : go.GoInt)) / (16 : go.GoInt) : go.GoInt)) : go.GoInt)) * (79 : go.GoInt) : go.GoInt));
        var _dumper = (go._internal.encoding.hex.Hex_dumper.dumper(go.Go.asInterface((go.Go.setRef(_buf, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstringsdotstrings_builderdotbuilder.__type__godot_internaldotstringsdotStrings_builderdotBuilder })) : go.Ref<go._internal.strings.Strings_builder.Builder>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstringsdotstrings_builderdotbuilder.__type__godot_internaldotstringsdotStrings_builderdotBuilder }))) : go._internal.io.Io_writecloser.WriteCloser);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/hex/hex.go#L140"
        _dumper.write(_data);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/hex/hex.go#L141"
        _dumper.close();
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/hex/hex.go#L142"
        return (_buf.string() : go.GoString)?.__copy__();
    }
