package go._internal.mime;
import go._internal.errors.Errors;
import go._internal.encoding.base64.Base64;
import go._internal.strings.Strings;
import go._internal.fmt.Fmt;
import go._internal.sort.Sort;
import go._internal.unicode.Unicode;
import go._internal.os.Os;
import go._internal.bufio.Bufio;
import go._internal.bytes.Bytes;
import go._internal.io.Io;
import go._internal.unicode.utf8.Utf8;
function formatMediaType(_t:go.GoString, _param:go.GoMap<go.GoString, go.GoString>):go.GoString {
        var _b:go._internal.strings.Strings_builder.Builder = ({} : go._internal.strings.Strings_builder.Builder);
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L22"
        {
            var __tmp__ = go._internal.strings.Strings_cut.cut(_t?.__copy__(), ("/" : go.GoString)), _major:go.GoString = __tmp__._0, _sub:go.GoString = __tmp__._1, _ok:Bool = __tmp__._2;
            if (!_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L23"
                if (!go._internal.mime.Mime__istoken._isToken(_t?.__copy__())) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L24"
                    return (go.Go.str() : go.GoString)?.__copy__();
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L26"
                _b.writeString(go._internal.strings.Strings_tolower.toLower(_t?.__copy__())?.__copy__());
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L28"
                if ((!go._internal.mime.Mime__istoken._isToken(_major?.__copy__()) || !go._internal.mime.Mime__istoken._isToken(_sub?.__copy__()) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L29"
                    return (go.Go.str() : go.GoString)?.__copy__();
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L31"
                _b.writeString(go._internal.strings.Strings_tolower.toLower(_major?.__copy__())?.__copy__());
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L32"
                _b.writeByte((47 : go.GoUInt8));
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L33"
                _b.writeString(go._internal.strings.Strings_tolower.toLower(_sub?.__copy__())?.__copy__());
            };
        };
        var _attrs = (new go.Slice<go.GoString>((0 : go.GoInt).toBasic(), (_param.length)).__setString__() : go.Slice<go.GoString>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L37"
        if (_param != null) for (_a => _ in _param) {
            _attrs = (_attrs.__append__(_a?.__copy__()) : go.Slice<go.GoString>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L40"
        go._internal.sort.Sort_strings.strings(_attrs);
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L42"
        if (_attrs != null) for (__0 => _attribute in _attrs) {
            var _value = ((_param[_attribute] ?? ("" : go.GoString))?.__copy__() : go.GoString);
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L44"
            _b.writeByte((59 : go.GoUInt8));
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L45"
            _b.writeByte((32 : go.GoUInt8));
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L46"
            if (!go._internal.mime.Mime__istoken._isToken(_attribute?.__copy__())) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L47"
                return (go.Go.str() : go.GoString)?.__copy__();
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L49"
            _b.writeString(go._internal.strings.Strings_tolower.toLower(_attribute?.__copy__())?.__copy__());
            var _needEnc = (go._internal.mime.Mime__needsencoding._needsEncoding(_value?.__copy__()) : Bool);
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L52"
            if (_needEnc) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L54"
                _b.writeByte((42 : go.GoUInt8));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L56"
            _b.writeByte((61 : go.GoUInt8));
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L58"
            if (_needEnc) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L59"
                _b.writeString(("utf-8\'\'" : go.GoString));
                var _offset = (0 : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L62"
                {
                    var _index = (0 : go.GoInt);
                    while ((_index < (_value.length) : Bool)) {
                        var _ch = (_value[(_index : go.GoInt)] : go.GoUInt8);
//"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L66"
                        if (((((((_ch <= (32 : go.GoUInt8) : Bool) || (_ch >= (127 : go.GoUInt8) : Bool) : Bool) || _ch == ((42 : go.GoUInt8)) : Bool) || _ch == ((39 : go.GoUInt8)) : Bool) || _ch == ((37 : go.GoUInt8)) : Bool) || go._internal.mime.Mime__istspecial._isTSpecial((_ch : go.GoInt32)) : Bool)) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L70"
                            _b.writeString((_value.__slice__(_offset, _index) : go.GoString).__copy__());
                            _offset = (_index + (1 : go.GoInt) : go.GoInt);
                            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L73"
                            _b.writeByte((37 : go.GoUInt8));
                            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L74"
                            _b.writeByte(("0123456789ABCDEF" : go.GoString)[((_ch >> (4i64 : go.GoUInt64) : go.GoUInt8) : go.GoInt)]);
                            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L75"
                            _b.writeByte(("0123456789ABCDEF" : go.GoString)[((_ch & (15 : go.GoUInt8) : go.GoUInt8) : go.GoInt)]);
                        };
                        _index++;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L78"
                _b.writeString((_value.__slice__(_offset) : go.GoString)?.__copy__());
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L79"
                continue;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L82"
            if (go._internal.mime.Mime__istoken._isToken(_value?.__copy__())) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L83"
                _b.writeString(_value?.__copy__());
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L84"
                continue;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L87"
            _b.writeByte((34 : go.GoUInt8));
            var _offset = (0 : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L89"
            {
                var _index = (0 : go.GoInt);
                while ((_index < (_value.length) : Bool)) {
                    var _character = (_value[(_index : go.GoInt)] : go.GoUInt8);
//"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L91"
                    if (((_character == (34 : go.GoUInt8)) || (_character == (92 : go.GoUInt8)) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L92"
                        _b.writeString((_value.__slice__(_offset, _index) : go.GoString).__copy__());
                        _offset = _index;
                        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L94"
                        _b.writeByte((92 : go.GoUInt8));
                    };
                    _index++;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L97"
            _b.writeString((_value.__slice__(_offset) : go.GoString)?.__copy__());
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L98"
            _b.writeByte((34 : go.GoUInt8));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/mediatype.go#L100"
        return (_b.string() : go.GoString)?.__copy__();
    }
