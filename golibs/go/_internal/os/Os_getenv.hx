package go._internal.os;
function getenv(_key:go.GoString):go.GoString {
        return std.Sys.getEnv(_key) ?? "";
    }
