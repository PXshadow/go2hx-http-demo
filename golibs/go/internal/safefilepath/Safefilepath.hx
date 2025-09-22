package go.internal.safefilepath;
/**
    * Package safefilepath manipulates operating-system file paths.
**/
class Safefilepath {
    /**
        * FromFS converts a slash-separated path into an operating-system path.
        * 
        * FromFS returns an error if the path cannot be represented by the operating
        * system. For example, paths containing '\' and ':' characters are rejected
        * on Windows.
        * @see https://pkg.go.dev/internal/safefilepath/#FromFS
    **/
    static public inline function fromFS(_path:go.GoString):{ var _0 : go.GoString; var _1 : go.Error; } return go._internal.internal.safefilepath.Safefilepath_fromfs.fromFS(_path);
}
