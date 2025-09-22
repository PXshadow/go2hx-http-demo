package go._internal.hash.crc32;
import go._internal.errors.Errors;
function _ieeeInit():Void {
        //"file:///C:/Users/conta/.go/go1.21.3/src/hash/crc32/crc32.go#L109"
        if (go._internal.hash.crc32.Crc32__archavailableieee._archAvailableIEEE()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/hash/crc32/crc32.go#L110"
            go._internal.hash.crc32.Crc32__archinitieee._archInitIEEE();
            go._internal.hash.crc32.Crc32__updateieee._updateIEEE = go._internal.hash.crc32.Crc32__archupdateieee._archUpdateIEEE;
        } else {
            go._internal.hash.crc32.Crc32__ieeetable8._ieeeTable8 = go._internal.hash.crc32.Crc32__slicingmaketable._slicingMakeTable((-306674912u32 : go.GoUInt32));
            go._internal.hash.crc32.Crc32__updateieee._updateIEEE = function(_crc:go.GoUInt32, _p:go.Slice<go.GoUInt8>):go.GoUInt32 {
                //"file:///C:/Users/conta/.go/go1.21.3/src/hash/crc32/crc32.go#L116"
                return go._internal.hash.crc32.Crc32__slicingupdate._slicingUpdate(_crc, go._internal.hash.crc32.Crc32__ieeetable8._ieeeTable8, _p);
            };
        };
    }
