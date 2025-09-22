package go._internal.io.fs;
import go._internal.errors.Errors;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.oserror.Oserror;
import go._internal.path.Path;
import go._internal.sort.Sort;
import go._internal.io.Io;
function _errInvalid():go.Error {
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/fs/fs.go#L144"
        return go._internal.internal.oserror.Oserror_errinvalid.errInvalid;
    }
