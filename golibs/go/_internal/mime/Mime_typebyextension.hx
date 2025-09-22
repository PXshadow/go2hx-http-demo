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
function typeByExtension(_ext:go.GoString):go.GoString {
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type.go#L112"
        go._internal.mime.Mime__once._once.do_(go._internal.mime.Mime__initmime._initMime);
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type.go#L115"
        {
            var __tmp__ = go._internal.mime.Mime__mimetypes._mimeTypes.load(new go.AnyInterface(_ext, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)))), _v:go.AnyInterface = __tmp__._0, _ok:Bool = __tmp__._1;
            if (_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type.go#L116"
                return (go.Go.typeAssert(_v, go._internal.internal.reflect.GoType.basic(string_kind)) : go.GoString)?.__copy__();
            };
        };
        var _buf:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(10, 10).__setNumber32__();
        var _lower = (_buf.__slice__(0, (0 : go.GoInt)) : go.Slice<go.GoUInt8>);
        {};
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type.go#L125"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_ext.length) : Bool)) {
                var _c = (_ext[(_i : go.GoInt)] : go.GoUInt8);
//"file:///C:/Users/conta/.go/go1.21.3/src/mime/type.go#L127"
                if ((_c >= (128 : go.GoUInt8) : Bool)) {
                    var __tmp__ = go._internal.mime.Mime__mimetypeslower._mimeTypesLower.load(new go.AnyInterface(go._internal.strings.Strings_tolower.toLower(_ext.__copy__()), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)))), _si:go.AnyInterface = __tmp__._0, __0:Bool = __tmp__._1;
                    var __tmp__ = @:castTranslate try {
                        { _0 : (go.Go.typeAssert(_si, go._internal.internal.reflect.GoType.basic(string_kind)) : go.GoString), _1 : true };
                    } catch(__exception__) {
                        { _0 : ("" : go.GoString), _1 : false };
                    }, _s = __tmp__._0, __1 = __tmp__._1;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type.go#L131"
                    return _s.__copy__();
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/mime/type.go#L133"
                if ((((65 : go.GoUInt8) <= _c : Bool) && (_c <= (90 : go.GoUInt8) : Bool) : Bool)) {
                    _lower = (_lower.__append__((_c + (32 : go.GoUInt8) : go.GoUInt8)) : go.Slice<go.GoUInt8>);
                } else {
                    _lower = (_lower.__append__(_c) : go.Slice<go.GoUInt8>);
                };
                _i++;
            };
        };
        var __tmp__ = go._internal.mime.Mime__mimetypeslower._mimeTypesLower.load(new go.AnyInterface((_lower : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)))), _si:go.AnyInterface = __tmp__._0, __0:Bool = __tmp__._1;
        var __tmp__ = @:castTranslate try {
            { _0 : (go.Go.typeAssert(_si, go._internal.internal.reflect.GoType.basic(string_kind)) : go.GoString), _1 : true };
        } catch(__exception__) {
            { _0 : ("" : go.GoString), _1 : false };
        }, _s = __tmp__._0, __1 = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type.go#L141"
        return _s?.__copy__();
    }
