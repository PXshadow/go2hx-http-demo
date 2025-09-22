package go._internal.io.fs;
import go._internal.errors.Errors;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.oserror.Oserror;
import go._internal.path.Path;
import go._internal.sort.Sort;
import go._internal.io.Io;
function _hasMeta(_path:go.GoString):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/glob.go#L122"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_path.length) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/glob.go#L123"
                {
                    final __value__ = _path[(_i : go.GoInt)];
                    if (__value__ == ((42 : go.GoUInt8)) || __value__ == ((63 : go.GoUInt8)) || __value__ == ((91 : go.GoUInt8)) || __value__ == ((92 : go.GoUInt8))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/glob.go#L125"
                        return true;
                    };
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/glob.go#L128"
        return false;
    }
