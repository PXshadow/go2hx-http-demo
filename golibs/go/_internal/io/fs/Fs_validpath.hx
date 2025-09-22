package go._internal.io.fs;
import go._internal.errors.Errors;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.oserror.Oserror;
import go._internal.path.Path;
import go._internal.sort.Sort;
import go._internal.io.Io;
function validPath(_name:go.GoString):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/fs.go#L48"
        if (!go._internal.unicode.utf8.Utf8_validstring.validString(_name?.__copy__())) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/fs.go#L49"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/fs.go#L52"
        if (_name == (("." : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/fs.go#L54"
            return true;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/fs.go#L58"
        while (true) {
            var _i = (0 : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/fs.go#L60"
            while (((_i < (_name.length) : Bool) && (_name[(_i : go.GoInt)] != (47 : go.GoUInt8)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/fs.go#L61"
                _i++;
            };
            var _elem = ((_name.__slice__(0, _i) : go.GoString)?.__copy__() : go.GoString);
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/fs.go#L64"
            if (((_elem == ((go.Go.str() : go.GoString)) || _elem == (("." : go.GoString)) : Bool) || (_elem == (".." : go.GoString)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/fs.go#L65"
                return false;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/fs.go#L67"
            if (_i == ((_name.length))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/fs.go#L68"
                return true;
            };
            _name = (_name.__slice__((_i + (1 : go.GoInt) : go.GoInt)) : go.GoString)?.__copy__();
        };
    }
