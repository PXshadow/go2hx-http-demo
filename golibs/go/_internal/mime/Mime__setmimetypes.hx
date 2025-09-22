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
function _setMimeTypes(_lowerExt:go.GoMap<go.GoString, go.GoString>, _mixExt:go.GoMap<go.GoString, go.GoString>):Void {
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type.go#L34"
            go._internal.mime.Mime__clearsyncmap._clearSyncMap((go.Go.setRef(go._internal.mime.Mime__mimetypes._mimeTypes, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_map_dotmap_.__type__godot_internaldotsyncdotSync_map_dotMap_ })) : go.Ref<go._internal.sync.Sync_map_.Map_>));
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type.go#L35"
            go._internal.mime.Mime__clearsyncmap._clearSyncMap((go.Go.setRef(go._internal.mime.Mime__mimetypeslower._mimeTypesLower, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_map_dotmap_.__type__godot_internaldotsyncdotSync_map_dotMap_ })) : go.Ref<go._internal.sync.Sync_map_.Map_>));
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type.go#L36"
            go._internal.mime.Mime__clearsyncmap._clearSyncMap((go.Go.setRef(go._internal.mime.Mime__extensions._extensions, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_map_dotmap_.__type__godot_internaldotsyncdotSync_map_dotMap_ })) : go.Ref<go._internal.sync.Sync_map_.Map_>));
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type.go#L38"
            if (_lowerExt != null) for (_k => _v in _lowerExt) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type.go#L39"
                go._internal.mime.Mime__mimetypeslower._mimeTypesLower.store(new go.AnyInterface(_k, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))), new go.AnyInterface(_v, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type.go#L41"
            if (_mixExt != null) for (_k => _v in _mixExt) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type.go#L42"
                go._internal.mime.Mime__mimetypes._mimeTypes.store(new go.AnyInterface(_k, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))), new go.AnyInterface(_v, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type.go#L45"
            go._internal.mime.Mime__extensionsmu._extensionsMu.lock();
            {
                final __f__ = go._internal.mime.Mime__extensionsmu._extensionsMu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type.go#L47"
            if (_lowerExt != null) for (_k => _v in _lowerExt) {
                var __tmp__ = go._internal.mime.Mime_parsemediatype.parseMediaType(_v?.__copy__()), _justType:go.GoString = __tmp__._0, __0:go.GoMap<go.GoString, go.GoString> = __tmp__._1, _err:go.Error = __tmp__._2;
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type.go#L49"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type.go#L50"
                    throw ({
                        final __t__ = _err;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    });
                };
                var _exts:go.Slice<go.GoString> = (null : go.Slice<go.GoString>);
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type.go#L53"
                {
                    var __tmp__ = go._internal.mime.Mime__extensions._extensions.load(new go.AnyInterface(_justType, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)))), _ei:go.AnyInterface = __tmp__._0, _ok:Bool = __tmp__._1;
                    if (_ok) {
                        _exts = (go.Go.typeAssert(_ei, go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) })) : go.Slice<go.GoString>);
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/type.go#L56"
                go._internal.mime.Mime__extensions._extensions.store(new go.AnyInterface(_justType, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))), new go.AnyInterface((_exts.__append__(_k?.__copy__()) : go.Slice<go.GoString>), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }))));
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
