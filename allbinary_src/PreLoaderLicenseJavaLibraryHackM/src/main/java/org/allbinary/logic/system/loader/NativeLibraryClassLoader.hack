// Generated Code Do Not Modify
namespace org\allbinary\logic\system\loader;

class NativeLibraryClassLoader extends \java\lang\ClassLoader {
    public dynamic $message = null;
    public static bool $jci_NativeLibraryClassLoader = false;

    public static function jclinit(): void {
        if (self::$jci_NativeLibraryClassLoader) {
            return;
        }
        self::$jci_NativeLibraryClassLoader = true;
    }

    public function initFields_NativeLibraryClassLoader(): this {
        $this->message = 'This Class Loader Does Not Load Classes - Only For Loading and Unloading of Native Libraries';
        return $this;
    }
    public function jinit_NativeLibraryClassLoader_1(dynamic $parent): this {
        $this->jinit_ClassLoader_1($parent);
        $this->initFields_NativeLibraryClassLoader();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_NativeLibraryClassLoader(): void {
    \org\allbinary\logic\system\loader\NativeLibraryClassLoader::jclinit();
}

