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
function _loadMimeGlobsFile(_filename:go.GoString):go.Error {
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            var __tmp__ = go._internal.os.Os_open.open(_filename?.__copy__()), _f:go.Ref<go._internal.os.Os_file.File> = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type_unix.go#L36"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type_unix.go#L37"
                return _err;
            };
            {
                final __f__ = _f.close;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            var _scanner = go._internal.bufio.Bufio_newscanner.newScanner(go.Go.asInterface(_f, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotosdotos_filedotfile.__type__godot_internaldotosdotOs_filedotFile })));
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type_unix.go#L42"
            while (_scanner.scan()) {
                var _fields = go._internal.strings.Strings_split.split(_scanner.text()?.__copy__(), (":" : go.GoString));
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type_unix.go#L45"
                if (((((_fields.length) < (3 : go.GoInt) : Bool) || ((_fields[(0 : go.GoInt)].length) < (1 : go.GoInt) : Bool) : Bool) || ((_fields[(2 : go.GoInt)].length) < (3 : go.GoInt) : Bool) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type_unix.go#L46"
                    continue;
                } else if (((_fields[(0 : go.GoInt)][(0 : go.GoInt)] == ((35 : go.GoUInt8)) || _fields[(2 : go.GoInt)][(0 : go.GoInt)] != ((42 : go.GoUInt8)) : Bool) || (_fields[(2 : go.GoInt)][(1 : go.GoInt)] != (46 : go.GoUInt8)) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type_unix.go#L48"
                    continue;
                };
                var _extension = ((_fields[(2 : go.GoInt)].__slice__((1 : go.GoInt)) : go.GoString)?.__copy__() : go.GoString);
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type_unix.go#L52"
                if (go._internal.strings.Strings_containsany.containsAny(_extension?.__copy__(), ("?*[" : go.GoString))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type_unix.go#L62"
                    continue;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type_unix.go#L64"
                {
                    var __tmp__ = go._internal.mime.Mime__mimetypes._mimeTypes.load(new go.AnyInterface(_extension, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)))), __0:go.AnyInterface = __tmp__._0, _ok:Bool = __tmp__._1;
                    if (_ok) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type_unix.go#L68"
                        continue;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type_unix.go#L71"
                go._internal.mime.Mime__setextensiontype._setExtensionType(_extension?.__copy__(), _fields[(1 : go.GoInt)]?.__copy__());
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type_unix.go#L73"
            {
                var _err = (_scanner.err() : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type_unix.go#L74"
                    throw ({
                        final __t__ = _err;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    });
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type_unix.go#L76"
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
