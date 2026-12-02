use zed_extension_api as zed;

struct TmkUpExtension;

impl zed::Extension for TmkUpExtension {
    fn new() -> Self {
        Self
    }
}

zed::register_extension!(TmkUpExtension);
