package go._internal.io.fs;
import go._internal.errors.Errors;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.oserror.Oserror;
import go._internal.path.Path;
import go._internal.sort.Sort;
import go._internal.io.Io;
@:keep @:allow(go._internal.io.fs.Fs.PathError_asInterface) class PathError_static_extension {
    @:keep
    @:tdfield
    static public function timeout( _e:go.Ref<go._internal.io.fs.Fs_patherror.PathError>):Bool {
        @:recv var _e:go.Ref<go._internal.io.fs.Fs_patherror.PathError> = _e;
        var __tmp__ = @:castTranslate try {
            { _0 : (go.Go.typeAssert(({
                final __t__ = (@:checkr _e ?? throw "null pointer dereference").err;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }), go._internal.internal.reflect.GoType.interfaceType(false, [new go._internal.internal.reflect.MethodType("timeout", { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [] }, { get : () -> [go._internal.internal.reflect.GoType.basic(bool_kind)] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, { get : () -> go._internal.internal.reflect.GoType.invalidType })])) : go._internal.io.fs.Fs_t__interface_5.T__interface_5), _1 : true };
        } catch(__exception__) {
            { _0 : (null : go._internal.io.fs.Fs_t__interface_5.T__interface_5), _1 : false };
        }, _t = __tmp__._0, _ok = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/fs.go#L257"
        return (_ok && _t.timeout() : Bool);
    }
    @:keep
    @:tdfield
    static public function unwrap( _e:go.Ref<go._internal.io.fs.Fs_patherror.PathError>):go.Error {
        @:recv var _e:go.Ref<go._internal.io.fs.Fs_patherror.PathError> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/fs.go#L252"
        return (@:checkr _e ?? throw "null pointer dereference").err;
    }
    @:keep
    @:tdfield
    static public function error( _e:go.Ref<go._internal.io.fs.Fs_patherror.PathError>):go.GoString {
        @:recv var _e:go.Ref<go._internal.io.fs.Fs_patherror.PathError> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/fs.go#L250"
        return (((((@:checkr _e ?? throw "null pointer dereference").op + (" " : go.GoString)?.__copy__() : go.GoString) + (@:checkr _e ?? throw "null pointer dereference").path?.__copy__() : go.GoString) + (": " : go.GoString)?.__copy__() : go.GoString) + (@:checkr _e ?? throw "null pointer dereference").err.error()?.__copy__() : go.GoString)?.__copy__();
    }
}
