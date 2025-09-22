package go._internal.compress.gzip;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.bufio.Bufio;
import go._internal.hash.crc32.Crc32;
import go._internal.time.Time;
import go._internal.compress.flate.Flate;
@:keep var __init_go2hx__ = {
        try {
            var __tmp__0 = go._internal.compress.gzip.Gzip_errchecksum.errChecksum, __tmp__1 = go._internal.compress.gzip.Gzip_errheader.errHeader, __tmp__2 = go._internal.compress.gzip.Gzip__le._le;
        } catch(__exception__) if (__exception__.message != "__return__") throw __exception__;
        true;
    };
