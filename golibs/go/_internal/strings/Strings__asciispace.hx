package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
var _asciiSpace : go.GoArray<go.GoUInt8> = {
        var s:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(256, 256, ...[for (i in 0 ... 256) 0]);
        s[9] = (1 : go.GoUInt8);
        s[10] = (1 : go.GoUInt8);
        s[11] = (1 : go.GoUInt8);
        s[12] = (1 : go.GoUInt8);
        s[13] = (1 : go.GoUInt8);
        s[32] = (1 : go.GoUInt8);
        s;
    };
