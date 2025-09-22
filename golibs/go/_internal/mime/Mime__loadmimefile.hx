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
function _loadMimeFile(_filename:go.GoString):Void {
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            var __tmp__ = go._internal.os.Os_open.open(_filename?.__copy__()), _f:go.Ref<go._internal.os.Os_file.File> = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type_unix.go#L81"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type_unix.go#L82"
                return;
            };
            {
                final __f__ = _f.close;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            var _scanner = go._internal.bufio.Bufio_newscanner.newScanner(go.Go.asInterface(_f, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotosdotos_filedotfile.__type__godot_internaldotosdotOs_filedotFile })));
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type_unix.go#L87"
            while (_scanner.scan()) {
                var _fields = go._internal.strings.Strings_fields.fields(_scanner.text()?.__copy__());
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type_unix.go#L89"
                if ((((_fields.length) <= (1 : go.GoInt) : Bool) || (_fields[(0 : go.GoInt)][(0 : go.GoInt)] == (35 : go.GoUInt8)) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type_unix.go#L90"
                    continue;
                };
                var _mimeType = (_fields[(0 : go.GoInt)]?.__copy__() : go.GoString);
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type_unix.go#L93"
                if ((_fields.__slice__((1 : go.GoInt)) : go.Slice<go.GoString>) != null) for (__0 => _ext in (_fields.__slice__((1 : go.GoInt)) : go.Slice<go.GoString>)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type_unix.go#L94"
                    if (_ext[(0 : go.GoInt)] == ((35 : go.GoUInt8))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type_unix.go#L95"
                        break;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type_unix.go#L97"
                    go._internal.mime.Mime__setextensiontype._setExtensionType((("." : go.GoString) + _ext?.__copy__() : go.GoString)?.__copy__(), _mimeType?.__copy__());
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type_unix.go#L100"
            {
                var _err = (_scanner.err() : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type_unix.go#L101"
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
                return;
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
                return;
            };
        };
    }
