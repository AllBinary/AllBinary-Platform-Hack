// Generated Code Do Not Modify
namespace dynamic;

class NativeLibraryHelper extends \java\lang\Object_ {
    public dynamic $library = null;
    public static bool $jci_NativeLibraryHelper = false;

    public static function jclinit(): void {
        if (self::$jci_NativeLibraryHelper) {
            return;
        }
        self::$jci_NativeLibraryHelper = true;
    }

    public function initFields_NativeLibraryHelper(): this {
        return $this;
    }
    public function jinit_NativeLibraryHelper_1(dynamic $library): this {
        $this->jinit_Object_0();
        $this->initFields_NativeLibraryHelper();
        $this->library = $library;
        return $this;
    }
    public function load_0(): void {
        \java\lang\System::loadLibrary_1($this->library);
    }
}

<<__DynamicallyCallable>>
function jclinit_NativeLibraryHelper(): void {
    \dynamic\NativeLibraryHelper::jclinit();
}

