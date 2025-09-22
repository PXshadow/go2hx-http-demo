package go.io;
/**
    * Seek whence values.
    
    * seek relative to the origin of the file
**/
var seekStart : go.GoUInt64 = 0i64;
/**
    * Seek whence values.
    
    * seek relative to the current offset
**/
var seekCurrent : go.GoUInt64 = 1i64;
/**
    * Seek whence values.
    
    * seek relative to the end
**/
var seekEnd : go.GoUInt64 = 2i64;
/**
    * ErrShortWrite means that a write accepted fewer bytes than requested
    * but failed to return an explicit error.
    
    
**/
var errShortWrite(get, set) : go.Error;
private function get_errShortWrite():go.Error return go._internal.io.Io_errshortwrite.errShortWrite;
private function set_errShortWrite(v:go.Error):go.Error {
    go._internal.io.Io_errshortwrite.errShortWrite = v;
    return v;
}
/**
    * ErrShortBuffer means that a read required a longer buffer than was provided.
    
    
**/
var errShortBuffer(get, set) : go.Error;
private function get_errShortBuffer():go.Error return go._internal.io.Io_errshortbuffer.errShortBuffer;
private function set_errShortBuffer(v:go.Error):go.Error {
    go._internal.io.Io_errshortbuffer.errShortBuffer = v;
    return v;
}
/**
    * EOF is the error returned by Read when no more input is available.
    * (Read must return EOF itself, not an error wrapping EOF,
    * because callers will test for EOF using ==.)
    * Functions should return EOF only to signal a graceful end of input.
    * If the EOF occurs unexpectedly in a structured data stream,
    * the appropriate error is either ErrUnexpectedEOF or some other error
    * giving more detail.
    
    
**/
var eOF(get, set) : go.Error;
private function get_eOF():go.Error return go._internal.io.Io_eof.eOF;
private function set_eOF(v:go.Error):go.Error {
    go._internal.io.Io_eof.eOF = v;
    return v;
}
/**
    * ErrUnexpectedEOF means that EOF was encountered in the
    * middle of reading a fixed-size block or data structure.
    
    
**/
var errUnexpectedEOF(get, set) : go.Error;
private function get_errUnexpectedEOF():go.Error return go._internal.io.Io_errunexpectedeof.errUnexpectedEOF;
private function set_errUnexpectedEOF(v:go.Error):go.Error {
    go._internal.io.Io_errunexpectedeof.errUnexpectedEOF = v;
    return v;
}
/**
    * ErrNoProgress is returned by some clients of a Reader when
    * many calls to Read have failed to return any data or error,
    * usually the sign of a broken Reader implementation.
    
    
**/
var errNoProgress(get, set) : go.Error;
private function get_errNoProgress():go.Error return go._internal.io.Io_errnoprogress.errNoProgress;
private function set_errNoProgress(v:go.Error):go.Error {
    go._internal.io.Io_errnoprogress.errNoProgress = v;
    return v;
}
/**
    * Discard is a Writer on which all Write calls succeed
    * without doing anything.
    
    
**/
var discard(get, set) : Writer;
private function get_discard():Writer return go._internal.io.Io_discard.discard;
private function set_discard(v:Writer):go._internal.io.Io_writer.Writer {
    go._internal.io.Io_discard.discard = v;
    return v;
}
/**
    * ErrClosedPipe is the error used for read or write operations on a closed pipe.
    
    
**/
var errClosedPipe(get, set) : go.Error;
private function get_errClosedPipe():go.Error return go._internal.io.Io_errclosedpipe.errClosedPipe;
private function set_errClosedPipe(v:go.Error):go.Error {
    go._internal.io.Io_errclosedpipe.errClosedPipe = v;
    return v;
}
/**
    * Reader is the interface that wraps the basic Read method.
    * 
    * Read reads up to len(p) bytes into p. It returns the number of bytes
    * read (0 <= n <= len(p)) and any error encountered. Even if Read
    * returns n < len(p), it may use all of p as scratch space during the call.
    * If some data is available but not len(p) bytes, Read conventionally
    * returns what is available instead of waiting for more.
    * 
    * When Read encounters an error or end-of-file condition after
    * successfully reading n > 0 bytes, it returns the number of
    * bytes read. It may return the (non-nil) error from the same call
    * or return the error (and n == 0) from a subsequent call.
    * An instance of this general case is that a Reader returning
    * a non-zero number of bytes at the end of the input stream may
    * return either err == EOF or err == nil. The next Read should
    * return 0, EOF.
    * 
    * Callers should always process the n > 0 bytes returned before
    * considering the error err. Doing so correctly handles I/O errors
    * that happen after reading some bytes and also both of the
    * allowed EOF behaviors.
    * 
    * If len(p) == 0, Read should always return n == 0. It may return a
    * non-nil error if some error condition is known, such as EOF.
    * 
    * Implementations of Read are discouraged from returning a
    * zero byte count with a nil error, except when len(p) == 0.
    * Callers should treat a return of 0 and nil as indicating that
    * nothing happened; in particular it does not indicate EOF.
    * 
    * Implementations must not retain p.
    
    
    * @see https://pkg.go.dev/io/#Reader
**/
@:eager typedef Reader = go._internal.io.Io_reader.Reader;
/**
    * Writer is the interface that wraps the basic Write method.
    * 
    * Write writes len(p) bytes from p to the underlying data stream.
    * It returns the number of bytes written from p (0 <= n <= len(p))
    * and any error encountered that caused the write to stop early.
    * Write must return a non-nil error if it returns n < len(p).
    * Write must not modify the slice data, even temporarily.
    * 
    * Implementations must not retain p.
    
    
    * @see https://pkg.go.dev/io/#Writer
**/
@:eager typedef Writer = go._internal.io.Io_writer.Writer;
/**
    * Closer is the interface that wraps the basic Close method.
    * 
    * The behavior of Close after the first call is undefined.
    * Specific implementations may document their own behavior.
    
    
    * @see https://pkg.go.dev/io/#Closer
**/
@:eager typedef Closer = go._internal.io.Io_closer.Closer;
/**
    * Seeker is the interface that wraps the basic Seek method.
    * 
    * Seek sets the offset for the next Read or Write to offset,
    * interpreted according to whence:
    * SeekStart means relative to the start of the file,
    * SeekCurrent means relative to the current offset, and
    * SeekEnd means relative to the end
    * (for example, offset = -2 specifies the penultimate byte of the file).
    * Seek returns the new offset relative to the start of the
    * file or an error, if any.
    * 
    * Seeking to an offset before the start of the file is an error.
    * Seeking to any positive offset may be allowed, but if the new offset exceeds
    * the size of the underlying object the behavior of subsequent I/O operations
    * is implementation-dependent.
    
    
    * @see https://pkg.go.dev/io/#Seeker
**/
@:eager typedef Seeker = go._internal.io.Io_seeker.Seeker;
/**
    * ReadWriter is the interface that groups the basic Read and Write methods.
    
    
    * @see https://pkg.go.dev/io/#ReadWriter
**/
@:eager typedef ReadWriter = go._internal.io.Io_readwriter.ReadWriter;
/**
    * ReadCloser is the interface that groups the basic Read and Close methods.
    
    
    * @see https://pkg.go.dev/io/#ReadCloser
**/
@:eager typedef ReadCloser = go._internal.io.Io_readcloser.ReadCloser;
/**
    * WriteCloser is the interface that groups the basic Write and Close methods.
    
    
    * @see https://pkg.go.dev/io/#WriteCloser
**/
@:eager typedef WriteCloser = go._internal.io.Io_writecloser.WriteCloser;
/**
    * ReadWriteCloser is the interface that groups the basic Read, Write and Close methods.
    
    
    * @see https://pkg.go.dev/io/#ReadWriteCloser
**/
@:eager typedef ReadWriteCloser = go._internal.io.Io_readwritecloser.ReadWriteCloser;
/**
    * ReadSeeker is the interface that groups the basic Read and Seek methods.
    
    
    * @see https://pkg.go.dev/io/#ReadSeeker
**/
@:eager typedef ReadSeeker = go._internal.io.Io_readseeker.ReadSeeker;
/**
    * ReadSeekCloser is the interface that groups the basic Read, Seek and Close
    * methods.
    
    
    * @see https://pkg.go.dev/io/#ReadSeekCloser
**/
@:eager typedef ReadSeekCloser = go._internal.io.Io_readseekcloser.ReadSeekCloser;
/**
    * WriteSeeker is the interface that groups the basic Write and Seek methods.
    
    
    * @see https://pkg.go.dev/io/#WriteSeeker
**/
@:eager typedef WriteSeeker = go._internal.io.Io_writeseeker.WriteSeeker;
/**
    * ReadWriteSeeker is the interface that groups the basic Read, Write and Seek methods.
    
    
    * @see https://pkg.go.dev/io/#ReadWriteSeeker
**/
@:eager typedef ReadWriteSeeker = go._internal.io.Io_readwriteseeker.ReadWriteSeeker;
/**
    * ReaderFrom is the interface that wraps the ReadFrom method.
    * 
    * ReadFrom reads data from r until EOF or error.
    * The return value n is the number of bytes read.
    * Any error except EOF encountered during the read is also returned.
    * 
    * The Copy function uses ReaderFrom if available.
    
    
    * @see https://pkg.go.dev/io/#ReaderFrom
**/
@:eager typedef ReaderFrom = go._internal.io.Io_readerfrom.ReaderFrom;
/**
    * WriterTo is the interface that wraps the WriteTo method.
    * 
    * WriteTo writes data to w until there's no more data to write or
    * when an error occurs. The return value n is the number of bytes
    * written. Any error encountered during the write is also returned.
    * 
    * The Copy function uses WriterTo if available.
    
    
    * @see https://pkg.go.dev/io/#WriterTo
**/
@:eager typedef WriterTo = go._internal.io.Io_writerto.WriterTo;
/**
    * ReaderAt is the interface that wraps the basic ReadAt method.
    * 
    * ReadAt reads len(p) bytes into p starting at offset off in the
    * underlying input source. It returns the number of bytes
    * read (0 <= n <= len(p)) and any error encountered.
    * 
    * When ReadAt returns n < len(p), it returns a non-nil error
    * explaining why more bytes were not returned. In this respect,
    * ReadAt is stricter than Read.
    * 
    * Even if ReadAt returns n < len(p), it may use all of p as scratch
    * space during the call. If some data is available but not len(p) bytes,
    * ReadAt blocks until either all the data is available or an error occurs.
    * In this respect ReadAt is different from Read.
    * 
    * If the n = len(p) bytes returned by ReadAt are at the end of the
    * input source, ReadAt may return either err == EOF or err == nil.
    * 
    * If ReadAt is reading from an input source with a seek offset,
    * ReadAt should not affect nor be affected by the underlying
    * seek offset.
    * 
    * Clients of ReadAt can execute parallel ReadAt calls on the
    * same input source.
    * 
    * Implementations must not retain p.
    
    
    * @see https://pkg.go.dev/io/#ReaderAt
**/
@:eager typedef ReaderAt = go._internal.io.Io_readerat.ReaderAt;
/**
    * WriterAt is the interface that wraps the basic WriteAt method.
    * 
    * WriteAt writes len(p) bytes from p to the underlying data stream
    * at offset off. It returns the number of bytes written from p (0 <= n <= len(p))
    * and any error encountered that caused the write to stop early.
    * WriteAt must return a non-nil error if it returns n < len(p).
    * 
    * If WriteAt is writing to a destination with a seek offset,
    * WriteAt should not affect nor be affected by the underlying
    * seek offset.
    * 
    * Clients of WriteAt can execute parallel WriteAt calls on the same
    * destination if the ranges do not overlap.
    * 
    * Implementations must not retain p.
    
    
    * @see https://pkg.go.dev/io/#WriterAt
**/
@:eager typedef WriterAt = go._internal.io.Io_writerat.WriterAt;
/**
    * ByteReader is the interface that wraps the ReadByte method.
    * 
    * ReadByte reads and returns the next byte from the input or
    * any error encountered. If ReadByte returns an error, no input
    * byte was consumed, and the returned byte value is undefined.
    * 
    * ReadByte provides an efficient interface for byte-at-time
    * processing. A Reader that does not implement  ByteReader
    * can be wrapped using bufio.NewReader to add this method.
    
    
    * @see https://pkg.go.dev/io/#ByteReader
**/
@:eager typedef ByteReader = go._internal.io.Io_bytereader.ByteReader;
/**
    * ByteScanner is the interface that adds the UnreadByte method to the
    * basic ReadByte method.
    * 
    * UnreadByte causes the next call to ReadByte to return the last byte read.
    * If the last operation was not a successful call to ReadByte, UnreadByte may
    * return an error, unread the last byte read (or the byte prior to the
    * last-unread byte), or (in implementations that support the Seeker interface)
    * seek to one byte before the current offset.
    
    
    * @see https://pkg.go.dev/io/#ByteScanner
**/
@:eager typedef ByteScanner = go._internal.io.Io_bytescanner.ByteScanner;
/**
    * ByteWriter is the interface that wraps the WriteByte method.
    
    
    * @see https://pkg.go.dev/io/#ByteWriter
**/
@:eager typedef ByteWriter = go._internal.io.Io_bytewriter.ByteWriter;
/**
    * RuneReader is the interface that wraps the ReadRune method.
    * 
    * ReadRune reads a single encoded Unicode character
    * and returns the rune and its size in bytes. If no character is
    * available, err will be set.
    
    
    * @see https://pkg.go.dev/io/#RuneReader
**/
@:eager typedef RuneReader = go._internal.io.Io_runereader.RuneReader;
/**
    * RuneScanner is the interface that adds the UnreadRune method to the
    * basic ReadRune method.
    * 
    * UnreadRune causes the next call to ReadRune to return the last rune read.
    * If the last operation was not a successful call to ReadRune, UnreadRune may
    * return an error, unread the last rune read (or the rune prior to the
    * last-unread rune), or (in implementations that support the Seeker interface)
    * seek to the start of the rune before the current offset.
    
    
    * @see https://pkg.go.dev/io/#RuneScanner
**/
@:eager typedef RuneScanner = go._internal.io.Io_runescanner.RuneScanner;
/**
    * StringWriter is the interface that wraps the WriteString method.
    
    
    * @see https://pkg.go.dev/io/#StringWriter
**/
@:eager typedef StringWriter = go._internal.io.Io_stringwriter.StringWriter;
/**
    * A LimitedReader reads from R but limits the amount of
    * data returned to just N bytes. Each call to Read
    * updates N to reflect the new amount remaining.
    * Read returns EOF when N <= 0 or when the underlying R returns EOF.
    
    
    * @see https://pkg.go.dev/io/#LimitedReader
**/
@:eager typedef LimitedReader = go._internal.io.Io_limitedreader.LimitedReader;
/**
    * SectionReader implements Read, Seek, and ReadAt on a section
    * of an underlying ReaderAt.
    
    
    * @see https://pkg.go.dev/io/#SectionReader
**/
@:eager typedef SectionReader = go._internal.io.Io_sectionreader.SectionReader;
/**
    * An OffsetWriter maps writes at offset base to offset base+off in the underlying writer.
    
    
    * @see https://pkg.go.dev/io/#OffsetWriter
**/
@:eager typedef OffsetWriter = go._internal.io.Io_offsetwriter.OffsetWriter;
/**
    * A PipeReader is the read half of a pipe.
    
    
    * @see https://pkg.go.dev/io/#PipeReader
**/
@:eager typedef PipeReader = go._internal.io.Io_pipereader.PipeReader;
/**
    * A PipeWriter is the write half of a pipe.
    
    
    * @see https://pkg.go.dev/io/#PipeWriter
**/
@:eager typedef PipeWriter = go._internal.io.Io_pipewriter.PipeWriter;
@:eager typedef LimitedReader_asInterface = go._internal.io.Io_limitedreader_asinterface.LimitedReader_asInterface;
@:eager typedef LimitedReaderPointer = go._internal.io.Io_limitedreaderpointer.LimitedReaderPointer;
@:eager typedef SectionReader_asInterface = go._internal.io.Io_sectionreader_asinterface.SectionReader_asInterface;
@:eager typedef SectionReaderPointer = go._internal.io.Io_sectionreaderpointer.SectionReaderPointer;
@:eager typedef OffsetWriter_asInterface = go._internal.io.Io_offsetwriter_asinterface.OffsetWriter_asInterface;
@:eager typedef OffsetWriterPointer = go._internal.io.Io_offsetwriterpointer.OffsetWriterPointer;
@:eager typedef PipeReader_asInterface = go._internal.io.Io_pipereader_asinterface.PipeReader_asInterface;
@:eager typedef PipeReaderPointer = go._internal.io.Io_pipereaderpointer.PipeReaderPointer;
@:eager typedef PipeWriter_asInterface = go._internal.io.Io_pipewriter_asinterface.PipeWriter_asInterface;
@:eager typedef PipeWriterPointer = go._internal.io.Io_pipewriterpointer.PipeWriterPointer;
@:eager typedef LimitedReaderPointer_asInterface = go._internal.io.Io_limitedreaderpointer_asinterface.LimitedReaderPointer_asInterface;
@:eager typedef LimitedReaderPointerPointer = go._internal.io.Io_limitedreaderpointerpointer.LimitedReaderPointerPointer;
@:eager typedef SectionReaderPointer_asInterface = go._internal.io.Io_sectionreaderpointer_asinterface.SectionReaderPointer_asInterface;
@:eager typedef SectionReaderPointerPointer = go._internal.io.Io_sectionreaderpointerpointer.SectionReaderPointerPointer;
@:eager typedef OffsetWriterPointer_asInterface = go._internal.io.Io_offsetwriterpointer_asinterface.OffsetWriterPointer_asInterface;
@:eager typedef OffsetWriterPointerPointer = go._internal.io.Io_offsetwriterpointerpointer.OffsetWriterPointerPointer;
@:eager typedef PipeReaderPointer_asInterface = go._internal.io.Io_pipereaderpointer_asinterface.PipeReaderPointer_asInterface;
@:eager typedef PipeReaderPointerPointer = go._internal.io.Io_pipereaderpointerpointer.PipeReaderPointerPointer;
@:eager typedef PipeWriterPointer_asInterface = go._internal.io.Io_pipewriterpointer_asinterface.PipeWriterPointer_asInterface;
@:eager typedef PipeWriterPointerPointer = go._internal.io.Io_pipewriterpointerpointer.PipeWriterPointerPointer;
/**
    * Package io provides basic interfaces to I/O primitives.
    * Its primary job is to wrap existing implementations of such primitives,
    * such as those in package os, into shared public interfaces that
    * abstract the functionality, plus some other related primitives.
    * 
    * Because these interfaces and primitives wrap lower-level operations with
    * various implementations, unless otherwise informed clients should not
    * assume they are safe for parallel execution.
**/
class Io {
    /**
        * WriteString writes the contents of the string s to w, which accepts a slice of bytes.
        * If w implements StringWriter, its WriteString method is invoked directly.
        * Otherwise, w.Write is called exactly once.
        * @see https://pkg.go.dev/io/#WriteString
    **/
    static public inline function writeString(_w:Writer, _s:go.GoString):{ var _0 : go.GoInt; var _1 : go.Error; } return go._internal.io.Io_writestring.writeString(_w, _s);
    /**
        * ReadAtLeast reads from r into buf until it has read at least min bytes.
        * It returns the number of bytes copied and an error if fewer bytes were read.
        * The error is EOF only if no bytes were read.
        * If an EOF happens after reading fewer than min bytes,
        * ReadAtLeast returns ErrUnexpectedEOF.
        * If min is greater than the length of buf, ReadAtLeast returns ErrShortBuffer.
        * On return, n >= min if and only if err == nil.
        * If r returns an error having read at least min bytes, the error is dropped.
        * @see https://pkg.go.dev/io/#ReadAtLeast
    **/
    static public inline function readAtLeast(_r:Reader, _buf:go.Slice<go.GoUInt8>, _min:go.GoInt):{ var _0 : go.GoInt; var _1 : go.Error; } return go._internal.io.Io_readatleast.readAtLeast(_r, _buf, _min);
    /**
        * ReadFull reads exactly len(buf) bytes from r into buf.
        * It returns the number of bytes copied and an error if fewer bytes were read.
        * The error is EOF only if no bytes were read.
        * If an EOF happens after reading some but not all the bytes,
        * ReadFull returns ErrUnexpectedEOF.
        * On return, n == len(buf) if and only if err == nil.
        * If r returns an error having read at least len(buf) bytes, the error is dropped.
        * @see https://pkg.go.dev/io/#ReadFull
    **/
    static public inline function readFull(_r:Reader, _buf:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return go._internal.io.Io_readfull.readFull(_r, _buf);
    /**
        * CopyN copies n bytes (or until an error) from src to dst.
        * It returns the number of bytes copied and the earliest
        * error encountered while copying.
        * On return, written == n if and only if err == nil.
        * 
        * If dst implements the ReaderFrom interface,
        * the copy is implemented using it.
        * @see https://pkg.go.dev/io/#CopyN
    **/
    static public inline function copyN(_dst:Writer, _src:Reader, _n:go.GoInt64):{ var _0 : go.GoInt64; var _1 : go.Error; } return go._internal.io.Io_copyn.copyN(_dst, _src, _n);
    /**
        * Copy copies from src to dst until either EOF is reached
        * on src or an error occurs. It returns the number of bytes
        * copied and the first error encountered while copying, if any.
        * 
        * A successful Copy returns err == nil, not err == EOF.
        * Because Copy is defined to read from src until EOF, it does
        * not treat an EOF from Read as an error to be reported.
        * 
        * If src implements the WriterTo interface,
        * the copy is implemented by calling src.WriteTo(dst).
        * Otherwise, if dst implements the ReaderFrom interface,
        * the copy is implemented by calling dst.ReadFrom(src).
        * @see https://pkg.go.dev/io/#Copy
    **/
    static public inline function copy(_dst:Writer, _src:Reader):{ var _0 : go.GoInt64; var _1 : go.Error; } return go._internal.io.Io_copy.copy(_dst, _src);
    /**
        * CopyBuffer is identical to Copy except that it stages through the
        * provided buffer (if one is required) rather than allocating a
        * temporary one. If buf is nil, one is allocated; otherwise if it has
        * zero length, CopyBuffer panics.
        * 
        * If either src implements WriterTo or dst implements ReaderFrom,
        * buf will not be used to perform the copy.
        * @see https://pkg.go.dev/io/#CopyBuffer
    **/
    static public inline function copyBuffer(_dst:Writer, _src:Reader, _buf:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt64; var _1 : go.Error; } return go._internal.io.Io_copybuffer.copyBuffer(_dst, _src, _buf);
    /**
        * LimitReader returns a Reader that reads from r
        * but stops with EOF after n bytes.
        * The underlying implementation is a *LimitedReader.
        * @see https://pkg.go.dev/io/#LimitReader
    **/
    static public inline function limitReader(_r:Reader, _n:go.GoInt64):go._internal.io.Io_reader.Reader return go._internal.io.Io_limitreader.limitReader(_r, _n);
    /**
        * NewSectionReader returns a SectionReader that reads from r
        * starting at offset off and stops with EOF after n bytes.
        * @see https://pkg.go.dev/io/#NewSectionReader
    **/
    static public inline function newSectionReader(_r:ReaderAt, _off:go.GoInt64, _n:go.GoInt64):go.Ref<go._internal.io.Io_sectionreader.SectionReader> return go._internal.io.Io_newsectionreader.newSectionReader(_r, _off, _n);
    /**
        * NewOffsetWriter returns an OffsetWriter that writes to w
        * starting at offset off.
        * @see https://pkg.go.dev/io/#NewOffsetWriter
    **/
    static public inline function newOffsetWriter(_w:WriterAt, _off:go.GoInt64):go.Ref<go._internal.io.Io_offsetwriter.OffsetWriter> return go._internal.io.Io_newoffsetwriter.newOffsetWriter(_w, _off);
    /**
        * TeeReader returns a Reader that writes to w what it reads from r.
        * All reads from r performed through it are matched with
        * corresponding writes to w. There is no internal buffering -
        * the write must complete before the read completes.
        * Any error encountered while writing is reported as a read error.
        * @see https://pkg.go.dev/io/#TeeReader
    **/
    static public inline function teeReader(_r:Reader, _w:Writer):go._internal.io.Io_reader.Reader return go._internal.io.Io_teereader.teeReader(_r, _w);
    /**
        * NopCloser returns a ReadCloser with a no-op Close method wrapping
        * the provided Reader r.
        * If r implements WriterTo, the returned ReadCloser will implement WriterTo
        * by forwarding calls to r.
        * @see https://pkg.go.dev/io/#NopCloser
    **/
    static public inline function nopCloser(_r:Reader):go._internal.io.Io_readcloser.ReadCloser return go._internal.io.Io_nopcloser.nopCloser(_r);
    /**
        * ReadAll reads from r until an error or EOF and returns the data it read.
        * A successful call returns err == nil, not err == EOF. Because ReadAll is
        * defined to read from src until EOF, it does not treat an EOF from Read
        * as an error to be reported.
        * @see https://pkg.go.dev/io/#ReadAll
    **/
    static public inline function readAll(_r:Reader):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return go._internal.io.Io_readall.readAll(_r);
    /**
        * MultiReader returns a Reader that's the logical concatenation of
        * the provided input readers. They're read sequentially. Once all
        * inputs have returned EOF, Read will return EOF.  If any of the readers
        * return a non-nil, non-EOF error, Read will return that error.
        * @see https://pkg.go.dev/io/#MultiReader
    **/
    static public inline function multiReader(_readers:haxe.Rest<Reader>):go._internal.io.Io_reader.Reader return go._internal.io.Io_multireader.multiReader(...[for (i in _readers) i]);
    /**
        * MultiWriter creates a writer that duplicates its writes to all the
        * provided writers, similar to the Unix tee(1) command.
        * 
        * Each write is written to each listed writer, one at a time.
        * If a listed writer returns an error, that overall write operation
        * stops and returns the error; it does not continue down the list.
        * @see https://pkg.go.dev/io/#MultiWriter
    **/
    static public inline function multiWriter(_writers:haxe.Rest<Writer>):go._internal.io.Io_writer.Writer return go._internal.io.Io_multiwriter.multiWriter(...[for (i in _writers) i]);
    /**
        * Pipe creates a synchronous in-memory pipe.
        * It can be used to connect code expecting an io.Reader
        * with code expecting an io.Writer.
        * 
        * Reads and Writes on the pipe are matched one to one
        * except when multiple Reads are needed to consume a single Write.
        * That is, each Write to the PipeWriter blocks until it has satisfied
        * one or more Reads from the PipeReader that fully consume
        * the written data.
        * The data is copied directly from the Write to the corresponding
        * Read (or Reads); there is no internal buffering.
        * 
        * It is safe to call Read and Write in parallel with each other or with Close.
        * Parallel calls to Read and parallel calls to Write are also safe:
        * the individual calls will be gated sequentially.
        * @see https://pkg.go.dev/io/#Pipe
    **/
    static public inline function pipe():{ var _0 : go.Ref<go._internal.io.Io_pipereader.PipeReader>; var _1 : go.Ref<go._internal.io.Io_pipewriter.PipeWriter>; } return go._internal.io.Io_pipe.pipe();
}
