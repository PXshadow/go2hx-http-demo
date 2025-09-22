package go._internal.net.textproto;
import go._internal.strconv.Strconv;
import go._internal.bytes.Bytes;
import go._internal.errors.Errors;
import go._internal.fmt.Fmt;
import go._internal.bufio.Bufio;
import go._internal.net.Net;
import go._internal.strings.Strings;
import go._internal.io.Io;
function _parseCodeLine(_line:go.GoString, _expectCode:go.GoInt):{ var _0 : go.GoInt; var _1 : Bool; var _2 : go.GoString; var _3 : go.Error; } {
        var _code = (0 : go.GoInt), _continued = false, _message = ("" : go.GoString), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L196"
        if ((((_line.length) < (4 : go.GoInt) : Bool) || (_line[(3 : go.GoInt)] != ((32 : go.GoUInt8)) && _line[(3 : go.GoInt)] != ((45 : go.GoUInt8)) : Bool) : Bool)) {
            _err = go.Go.asInterface(((("short response: " : go.GoString) + _line?.__copy__() : go.GoString) : go._internal.net.textproto.Textproto_protocolerror.ProtocolError), _internal.gotype.Gotype___type__godot_internaldotnetdottextprotodottextproto_protocolerrordotprotocolerror.__type__godot_internaldotnetdottextprotodotTextproto_protocolerrordotProtocolError);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L198"
            return { _0 : _code, _1 : _continued, _2 : _message, _3 : _err };
        };
        _continued = _line[(3 : go.GoInt)] == ((45 : go.GoUInt8));
        {
            var __tmp__ = go._internal.strconv.Strconv_atoi.atoi((_line.__slice__((0 : go.GoInt), (3 : go.GoInt)) : go.GoString)?.__copy__());
            _code = @:tmpset0 __tmp__._0;
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L202"
        if (((_err != null) || (_code < (100 : go.GoInt) : Bool) : Bool)) {
            _err = go.Go.asInterface(((("invalid response code: " : go.GoString) + _line?.__copy__() : go.GoString) : go._internal.net.textproto.Textproto_protocolerror.ProtocolError), _internal.gotype.Gotype___type__godot_internaldotnetdottextprotodottextproto_protocolerrordotprotocolerror.__type__godot_internaldotnetdottextprotodotTextproto_protocolerrordotProtocolError);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L204"
            return { _0 : _code, _1 : _continued, _2 : _message, _3 : _err };
        };
        _message = (_line.__slice__((4 : go.GoInt)) : go.GoString)?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L207"
        if (((((((1 : go.GoInt) <= _expectCode : Bool) && (_expectCode < (10 : go.GoInt) : Bool) : Bool) && (_code / (100 : go.GoInt) : go.GoInt) != (_expectCode) : Bool) || ((((10 : go.GoInt) <= _expectCode : Bool) && (_expectCode < (100 : go.GoInt) : Bool) : Bool) && (_code / (10 : go.GoInt) : go.GoInt) != (_expectCode) : Bool) : Bool) || ((((100 : go.GoInt) <= _expectCode : Bool) && (_expectCode < (1000 : go.GoInt) : Bool) : Bool) && _code != (_expectCode) : Bool) : Bool)) {
            _err = go.Go.asInterface((go.Go.setRef((new go._internal.net.textproto.Textproto_error.Error(_code, _message?.__copy__()) : go._internal.net.textproto.Textproto_error.Error), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdottextprotodottextproto_errordoterror.__type__godot_internaldotnetdottextprotodotTextproto_errordotError })) : go.Ref<go._internal.net.textproto.Textproto_error.Error>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdottextprotodottextproto_errordoterror.__type__godot_internaldotnetdottextprotodotTextproto_errordotError }));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L212"
        return { _0 : _code, _1 : _continued, _2 : _message, _3 : _err };
    }
