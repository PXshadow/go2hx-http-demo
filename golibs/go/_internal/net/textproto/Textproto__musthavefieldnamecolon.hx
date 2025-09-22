package go._internal.net.textproto;
import go._internal.strconv.Strconv;
import go._internal.bytes.Bytes;
import go._internal.errors.Errors;
import go._internal.fmt.Fmt;
import go._internal.bufio.Bufio;
import go._internal.net.Net;
import go._internal.strings.Strings;
import go._internal.io.Io;
function _mustHaveFieldNameColon(_line:go.Slice<go.GoUInt8>):go.Error {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L590"
        if ((go._internal.bytes.Bytes_indexbyte.indexByte(_line, (58 : go.GoUInt8)) < (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L591"
            return go.Go.asInterface((go._internal.fmt.Fmt_sprintf.sprintf(("malformed MIME header: missing colon: %q" : go.GoString), new go.AnyInterface(_line, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) })))) : go._internal.net.textproto.Textproto_protocolerror.ProtocolError), _internal.gotype.Gotype___type__godot_internaldotnetdottextprotodottextproto_protocolerrordotprotocolerror.__type__godot_internaldotnetdottextprotodotTextproto_protocolerrordotProtocolError);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L593"
        return (null : go.Error);
    }
