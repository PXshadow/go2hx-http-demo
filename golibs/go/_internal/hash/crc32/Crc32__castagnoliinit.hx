package go._internal.hash.crc32;
import go._internal.errors.Errors;
function _castagnoliInit():Void {
        go._internal.hash.crc32.Crc32__castagnolitable._castagnoliTable = go._internal.hash.crc32.Crc32__simplemaketable._simpleMakeTable((-2097792136u32 : go.GoUInt32));
        //"file:///C:/Users/conta/.go/go1.21.3/src/hash/crc32/crc32.go#L86"
        if (go._internal.hash.crc32.Crc32__archavailablecastagnoli._archAvailableCastagnoli()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/hash/crc32/crc32.go#L87"
            go._internal.hash.crc32.Crc32__archinitcastagnoli._archInitCastagnoli();
            go._internal.hash.crc32.Crc32__updatecastagnoli._updateCastagnoli = go._internal.hash.crc32.Crc32__archupdatecastagnoli._archUpdateCastagnoli;
        } else {
            go._internal.hash.crc32.Crc32__castagnolitable8._castagnoliTable8 = go._internal.hash.crc32.Crc32__slicingmaketable._slicingMakeTable((-2097792136u32 : go.GoUInt32));
            go._internal.hash.crc32.Crc32__updatecastagnoli._updateCastagnoli = function(_crc:go.GoUInt32, _p:go.Slice<go.GoUInt8>):go.GoUInt32 {
                //"file:///C:/Users/conta/.go/go1.21.3/src/hash/crc32/crc32.go#L93"
                return go._internal.hash.crc32.Crc32__slicingupdate._slicingUpdate(_crc, go._internal.hash.crc32.Crc32__castagnolitable8._castagnoliTable8, _p);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/hash/crc32/crc32.go#L97"
        go._internal.hash.crc32.Crc32__havecastagnoli._haveCastagnoli.store(true);
    }
