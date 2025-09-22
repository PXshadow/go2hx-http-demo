package go._internal.net.textproto;
import go._internal.strconv.Strconv;
import go._internal.bytes.Bytes;
import go._internal.errors.Errors;
import go._internal.fmt.Fmt;
import go._internal.bufio.Bufio;
import go._internal.net.Net;
import go._internal.strings.Strings;
import go._internal.io.Io;
function _readMIMEHeader(_r:go.Ref<go._internal.net.textproto.Textproto_reader.Reader>, _maxMemory:go.GoInt64, _maxHeaders:go.GoInt64):{ var _0 : go._internal.net.textproto.Textproto_mimeheader.MIMEHeader; var _1 : go.Error; } {
        var _strs:go.Slice<go.GoString> = (null : go.Slice<go.GoString>);
        var _hint = (_r._upcomingHeaderKeys() : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L493"
        if ((_hint > (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L494"
            if ((_hint > (1000 : go.GoInt) : Bool)) {
                _hint = (1000 : go.GoInt);
            };
            _strs = (new go.Slice<go.GoString>((_hint : go.GoInt).toBasic(), 0).__setString__() : go.Slice<go.GoString>);
        };
        var _m = ((({
            final x = new go.GoMap.GoStringMap<go.Slice<go.GoString>>();
            x.__defaultValue__ = () -> (null : go.Slice<go.GoString>);
            {};
            x;
        } : go.GoMap<go.GoString, go.Slice<go.GoString>>) : go._internal.net.textproto.Textproto_mimeheader.MIMEHeader) : go._internal.net.textproto.Textproto_mimeheader.MIMEHeader);
        _maxMemory = (_maxMemory - ((400i64 : go.GoInt64)) : go.GoInt64);
        {};
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L509"
        {
            var __tmp__ = (@:checkr _r ?? throw "null pointer dereference").r.peek((1 : go.GoInt)), _buf:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
            if (((_err == null) && (((_buf[(0 : go.GoInt)] == (32 : go.GoUInt8)) || (_buf[(0 : go.GoInt)] == (9 : go.GoUInt8)) : Bool)) : Bool)) {
                var __tmp__ = _r._readLineSlice(), _line:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L511"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L512"
                    return { _0 : _m, _1 : _err };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L514"
                return { _0 : _m, _1 : go.Go.asInterface(((("malformed MIME header initial line: " : go.GoString) + (_line : go.GoString)?.__copy__() : go.GoString) : go._internal.net.textproto.Textproto_protocolerror.ProtocolError), _internal.gotype.Gotype___type__godot_internaldotnetdottextprotodottextproto_protocolerrordotprotocolerror.__type__godot_internaldotnetdottextprotodotTextproto_protocolerrordotProtocolError) };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L517"
        while (true) {
            var __tmp__ = _r._readContinuedLineSlice(go._internal.net.textproto.Textproto__musthavefieldnamecolon._mustHaveFieldNameColon), _kv:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L519"
            if ((_kv.length) == ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L520"
                return { _0 : _m, _1 : _err };
            };
            var __tmp__ = go._internal.bytes.Bytes_cut.cut(_kv, go._internal.net.textproto.Textproto__colon._colon), _k:go.Slice<go.GoUInt8> = __tmp__._0, _v:go.Slice<go.GoUInt8> = __tmp__._1, _ok:Bool = __tmp__._2;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L525"
            if (!_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L526"
                return { _0 : _m, _1 : go.Go.asInterface(((("malformed MIME header line: " : go.GoString) + (_kv : go.GoString)?.__copy__() : go.GoString) : go._internal.net.textproto.Textproto_protocolerror.ProtocolError), _internal.gotype.Gotype___type__godot_internaldotnetdottextprotodottextproto_protocolerrordotprotocolerror.__type__godot_internaldotnetdottextprotodotTextproto_protocolerrordotProtocolError) };
            };
            var __tmp__ = go._internal.net.textproto.Textproto__canonicalmimeheaderkey._canonicalMIMEHeaderKey(_k), _key:go.GoString = __tmp__._0, _ok:Bool = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L529"
            if (!_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L530"
                return { _0 : _m, _1 : go.Go.asInterface(((("malformed MIME header line: " : go.GoString) + (_kv : go.GoString)?.__copy__() : go.GoString) : go._internal.net.textproto.Textproto_protocolerror.ProtocolError), _internal.gotype.Gotype___type__godot_internaldotnetdottextprotodottextproto_protocolerrordotprotocolerror.__type__godot_internaldotnetdottextprotodotTextproto_protocolerrordotProtocolError) };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L532"
            if (_v != null) for (__0 => _c in _v) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L533"
                if (!go._internal.net.textproto.Textproto__validheadervaluebyte._validHeaderValueByte(_c)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L534"
                    return { _0 : _m, _1 : go.Go.asInterface(((("malformed MIME header line: " : go.GoString) + (_kv : go.GoString)?.__copy__() : go.GoString) : go._internal.net.textproto.Textproto_protocolerror.ProtocolError), _internal.gotype.Gotype___type__godot_internaldotnetdottextprotodottextproto_protocolerrordotprotocolerror.__type__godot_internaldotnetdottextprotodotTextproto_protocolerrordotProtocolError) };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L541"
            if (_key == ((go.Go.str() : go.GoString))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L542"
                continue;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L545"
            _maxHeaders--;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L546"
            if ((_maxHeaders < (0i64 : go.GoInt64) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L547"
                return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("message too large" : go.GoString)) };
            };
            var _value = ((go._internal.bytes.Bytes_trimleft.trimLeft(_v, (" \t" : go.GoString)) : go.GoString)?.__copy__() : go.GoString);
            var _vv = (_m[_key] ?? (null : go.Slice<go.GoString>));
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L554"
            if (_vv == null) {
                _maxMemory = (_maxMemory - ((_key.length : go.GoInt64)) : go.GoInt64);
                _maxMemory = (_maxMemory - ((200i64 : go.GoInt64)) : go.GoInt64);
            };
            _maxMemory = (_maxMemory - ((_value.length : go.GoInt64)) : go.GoInt64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L559"
            if ((_maxMemory < (0i64 : go.GoInt64) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L562"
                return { _0 : _m, _1 : go._internal.errors.Errors_new_.new_(("message too large" : go.GoString)) };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L564"
            if (((_vv == null) && ((_strs.length) > (0 : go.GoInt) : Bool) : Bool)) {
                {
                    final __tmp__0 = (_strs.__slice__(0, (1 : go.GoInt), (1 : go.GoInt)) : go.Slice<go.GoString>);
                    final __tmp__1 = (_strs.__slice__((1 : go.GoInt)) : go.Slice<go.GoString>);
                    _vv = @:binopAssign __tmp__0;
                    _strs = @:binopAssign __tmp__1;
                };
                _vv[(0 : go.GoInt)] = _value?.__copy__();
                _m[_key] = _vv;
            } else {
                _m[_key] = (_vv.__append__(_value?.__copy__()) : go.Slice<go.GoString>);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L576"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L577"
                return { _0 : _m, _1 : _err };
            };
        };
    }
