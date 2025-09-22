package go._internal.mime.multipart;
import go._internal.errors.Errors;
import go._internal.internal.godebug.Godebug;
import go._internal.strings.Strings;
import go._internal.bufio.Bufio;
import go._internal.mime.quotedprintable.Quotedprintable;
import go._internal.bytes.Bytes;
import go._internal.io.Io;
import go._internal.strconv.Strconv;
import go._internal.crypto.rand.Rand;
import go._internal.fmt.Fmt;
import go._internal.os.Os;
import go._internal.path.filepath.Filepath;
import go._internal.mime.Mime;
import go._internal.net.textproto.Textproto;
import go._internal.sort.Sort;
function _scanUntilBoundary(_buf:go.Slice<go.GoUInt8>, _dashBoundary:go.Slice<go.GoUInt8>, _nlDashBoundary:go.Slice<go.GoUInt8>, _total:go.GoInt64, _readErr:go.Error):{ var _0 : go.GoInt; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L240"
        if (_total == ((0i64 : go.GoInt64))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L242"
            if (go._internal.bytes.Bytes_hasprefix.hasPrefix(_buf, _dashBoundary)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L243"
                {
                    final __value__ = go._internal.mime.multipart.Multipart__matchafterprefix._matchAfterPrefix(_buf, _dashBoundary, _readErr);
                    if (__value__ == ((-1 : go.GoInt))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L245"
                        return { _0 : (_dashBoundary.length), _1 : (null : go.Error) };
                    } else if (__value__ == ((0 : go.GoInt))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L247"
                        return { _0 : (0 : go.GoInt), _1 : (null : go.Error) };
                    } else if (__value__ == ((1 : go.GoInt))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L249"
                        return { _0 : (0 : go.GoInt), _1 : go._internal.io.Io_eof.eOF };
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L252"
            if (go._internal.bytes.Bytes_hasprefix.hasPrefix(_dashBoundary, _buf)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L253"
                return { _0 : (0 : go.GoInt), _1 : _readErr };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L258"
        {
            var _i = (go._internal.bytes.Bytes_index.index(_buf, _nlDashBoundary) : go.GoInt);
            if ((_i >= (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L259"
                {
                    final __value__ = go._internal.mime.multipart.Multipart__matchafterprefix._matchAfterPrefix((_buf.__slice__(_i) : go.Slice<go.GoUInt8>), _nlDashBoundary, _readErr);
                    if (__value__ == ((-1 : go.GoInt))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L261"
                        return { _0 : (_i + (_nlDashBoundary.length) : go.GoInt), _1 : (null : go.Error) };
                    } else if (__value__ == ((0 : go.GoInt))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L263"
                        return { _0 : _i, _1 : (null : go.Error) };
                    } else if (__value__ == ((1 : go.GoInt))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L265"
                        return { _0 : _i, _1 : go._internal.io.Io_eof.eOF };
                    };
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L268"
        if (go._internal.bytes.Bytes_hasprefix.hasPrefix(_nlDashBoundary, _buf)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L269"
            return { _0 : (0 : go.GoInt), _1 : _readErr };
        };
        var _i = (go._internal.bytes.Bytes_lastindexbyte.lastIndexByte(_buf, _nlDashBoundary[(0 : go.GoInt)]) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L277"
        if (((_i >= (0 : go.GoInt) : Bool) && go._internal.bytes.Bytes_hasprefix.hasPrefix(_nlDashBoundary, (_buf.__slice__(_i) : go.Slice<go.GoUInt8>)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L278"
            return { _0 : _i, _1 : (null : go.Error) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L280"
        return { _0 : (_buf.length), _1 : _readErr };
    }
