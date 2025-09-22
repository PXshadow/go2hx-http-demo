package go._internal.io.fs;
import go._internal.errors.Errors;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.oserror.Oserror;
import go._internal.path.Path;
import go._internal.sort.Sort;
import go._internal.io.Io;
@:keep @:follow @:using(go._internal.io.fs.Fs_patherror_static_extension.PathError_static_extension) @:using(go._internal.io.fs.Fs_patherrorpointer_static_extension.PathErrorPointer_static_extension) typedef PathErrorPointer = go.Pointer<go._internal.io.fs.Fs_patherror.PathError>;
