use oboe_sys as ffi;

pub trait RawAudioStreamBase {
    fn _raw_base(&self) -> *const ffi::oboe_AudioStreamBase;
}

pub trait RawAudioStream {
    fn _raw_stream(&self) -> *mut ffi::oboe_AudioStream;
}

/// The raw marker for input stream
pub trait RawAudioInputStream {}

/// The raw marker for output stream
pub trait RawAudioOutputStream {}
