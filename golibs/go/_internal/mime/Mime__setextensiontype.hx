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
function _setExtensionType(_extension:go.GoString, _mimeType:go.GoString):go.Error {
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            var __tmp__ = go._internal.mime.Mime_parsemediatype.parseMediaType(_mimeType?.__copy__()), _justType:go.GoString = __tmp__._0, _param:go.GoMap<go.GoString, go.GoString> = __tmp__._1, _err:go.Error = __tmp__._2;
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type.go#L177"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type.go#L178"
                return _err;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type.go#L180"
            if ((go._internal.strings.Strings_hasprefix.hasPrefix(_mimeType?.__copy__(), ("text/" : go.GoString)) && ((_param[("charset" : go.GoString)] ?? ("" : go.GoString)) == (go.Go.str() : go.GoString)) : Bool)) {
                _param[("charset" : go.GoString)] = ("utf-8" : go.GoString);
                _mimeType = go._internal.mime.Mime_formatmediatype.formatMediaType(_mimeType?.__copy__(), _param)?.__copy__();
            };
            var _extLower = (go._internal.strings.Strings_tolower.toLower(_extension?.__copy__())?.__copy__() : go.GoString);
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type.go#L186"
            go._internal.mime.Mime__mimetypes._mimeTypes.store(new go.AnyInterface(_extension, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))), new go.AnyInterface(_mimeType, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))));
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type.go#L187"
            go._internal.mime.Mime__mimetypeslower._mimeTypesLower.store(new go.AnyInterface(_extLower, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))), new go.AnyInterface(_mimeType, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))));
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type.go#L189"
            go._internal.mime.Mime__extensionsmu._extensionsMu.lock();
            {
                final __f__ = go._internal.mime.Mime__extensionsmu._extensionsMu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            var _exts:go.Slice<go.GoString> = (null : go.Slice<go.GoString>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type.go#L192"
            {
                var __tmp__ = go._internal.mime.Mime__extensions._extensions.load(new go.AnyInterface(_justType, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)))), _ei:go.AnyInterface = __tmp__._0, _ok:Bool = __tmp__._1;
                if (_ok) {
                    _exts = (go.Go.typeAssert(_ei, go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) })) : go.Slice<go.GoString>);
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type.go#L195"
            if (_exts != null) for (__0 => _v in _exts) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type.go#L196"
                if (_v == (_extLower)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type.go#L197"
                    {
                        final __ret__:go.Error = (null : go.Error);
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return __ret__;
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type.go#L200"
            go._internal.mime.Mime__extensions._extensions.store(new go.AnyInterface(_justType, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))), new go.AnyInterface((_exts.__append__(_extLower?.__copy__()) : go.Slice<go.GoString>), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }))));
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type.go#L201"
            {
                final __ret__:go.Error = (null : go.Error);
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                return __ret__;
            };
            {
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw1 throw e;
                };
                return (null : go.Error);
            };
        } catch(__exception__) {
            {
                var exe:Dynamic = __exception__.native;
                if ((exe is haxe.ValueException)) exe = exe.value;
                if ((exe is go.AnyInterface.AnyInterfaceData) == false) {
                    if (__exception__.message == "__return__") throw "__return__";
                    exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                };
                go.Go.recover_exception = exe;
                {
                    function f() {
                        try {
                            {
                                for (defer in __deferstack__) {
                                    if (defer.ran) continue;
                                    defer.ran = true;
                                    defer.f();
                                };
                            };
                        } catch(__exception__2) {
                            var exe:Dynamic = __exception__2.native;
                            if ((exe is haxe.ValueException)) exe = exe.value;
                            if (!(exe is go.AnyInterface.AnyInterfaceData)) {
                                if (__exception__.message == "__return__") throw "__return__";
                                exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                            };
                            go.Go.recover_exception = exe;
                            f();
                        };
                    };
                    f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw3 throw e;
                };
                return (null : go.Error);
            };
        };
    }
