package go.net.http.internal;
/**
    
    
    
**/
var errLineTooLong(get, set) : go.Error;
private function get_errLineTooLong():go.Error return go._internal.net.http.internal.Internal_errlinetoolong.errLineTooLong;
private function set_errLineTooLong(v:go.Error):go.Error {
    go._internal.net.http.internal.Internal_errlinetoolong.errLineTooLong = v;
    return v;
}
/**
    * FlushAfterChunkWriter signals from the caller of NewChunkedWriter
    * that each chunk should be followed by a flush. It is used by the
    * http.Transport code to keep the buffering behavior for headers and
    * trailers, but flush out chunks aggressively in the middle for
    * request bodies which may be generated slowly. See Issue 6574.
    
    
    * @see https://pkg.go.dev/net/http/internal/#FlushAfterChunkWriter
**/
@:eager typedef FlushAfterChunkWriter = go._internal.net.http.internal.Internal_flushafterchunkwriter.FlushAfterChunkWriter;
@:eager typedef FlushAfterChunkWriter_asInterface = go._internal.net.http.internal.Internal_flushafterchunkwriter_asinterface.FlushAfterChunkWriter_asInterface;
@:eager typedef FlushAfterChunkWriterPointer = go._internal.net.http.internal.Internal_flushafterchunkwriterpointer.FlushAfterChunkWriterPointer;
@:eager typedef FlushAfterChunkWriterPointer_asInterface = go._internal.net.http.internal.Internal_flushafterchunkwriterpointer_asinterface.FlushAfterChunkWriterPointer_asInterface;
@:eager typedef FlushAfterChunkWriterPointerPointer = go._internal.net.http.internal.Internal_flushafterchunkwriterpointerpointer.FlushAfterChunkWriterPointerPointer;
/**
    * Package internal contains HTTP internals shared by net/http and
    * net/http/httputil.
**/
class Internal {
    /**
        * NewChunkedReader returns a new chunkedReader that translates the data read from r
        * out of HTTP "chunked" format before returning it.
        * The chunkedReader returns io.EOF when the final 0-length chunk is read.
        * 
        * NewChunkedReader is not needed by normal applications. The http package
        * automatically decodes chunking when reading response bodies.
        * @see https://pkg.go.dev/net/http/internal/#NewChunkedReader
    **/
    static public inline function newChunkedReader(_r:go._internal.io.Io_reader.Reader):go._internal.io.Io_reader.Reader return go._internal.net.http.internal.Internal_newchunkedreader.newChunkedReader(_r);
    /**
        * NewChunkedWriter returns a new chunkedWriter that translates writes into HTTP
        * "chunked" format before writing them to w. Closing the returned chunkedWriter
        * sends the final 0-length chunk that marks the end of the stream but does
        * not send the final CRLF that appears after trailers; trailers and the last
        * CRLF must be written separately.
        * 
        * NewChunkedWriter is not needed by normal applications. The http
        * package adds chunking automatically if handlers don't set a
        * Content-Length header. Using newChunkedWriter inside a handler
        * would result in double chunking or chunking with a Content-Length
        * length, both of which are wrong.
        * @see https://pkg.go.dev/net/http/internal/#NewChunkedWriter
    **/
    static public inline function newChunkedWriter(_w:go._internal.io.Io_writer.Writer):go._internal.io.Io_writecloser.WriteCloser return go._internal.net.http.internal.Internal_newchunkedwriter.newChunkedWriter(_w);
}
