// Generated Code Do Not Modify
namespace javax\microedition\lcdui;

class PreLoadPlatformImage extends \javax\microedition\lcdui\PlatformImage {
    public static bool $jci_PreLoadPlatformImage = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_PreLoadPlatformImage) {
            return;
        }
        self::$jci_PreLoadPlatformImage = true;
        self::$instance = (new \javax\microedition\lcdui\PreLoadPlatformImage())->jinit_PreLoadPlatformImage_0();
    }

    public function initFields_PreLoadPlatformImage(): this {
        return $this;
    }

    public function jinit_PreLoadPlatformImage_0(): this {
        $this->jinit_PlatformImage_0();
        $this->initFields_PreLoadPlatformImage();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_PreLoadPlatformImage(): void {
    \javax\microedition\lcdui\PreLoadPlatformImage::jclinit();
}

