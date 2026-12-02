// Generated Code Do Not Modify
namespace javax\microedition\lcdui;

class PostLoadPlatformImage extends \javax\microedition\lcdui\PlatformImage {
    public static bool $jci_PostLoadPlatformImage = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_PostLoadPlatformImage) {
            return;
        }
        self::$jci_PostLoadPlatformImage = true;
        self::$instance = (new \javax\microedition\lcdui\PostLoadPlatformImage())->jinit_PostLoadPlatformImage_0();
    }

    public function initFields_PostLoadPlatformImage(): this {
        return $this;
    }

    public function jinit_PostLoadPlatformImage_0(): this {
        $this->jinit_PlatformImage_0();
        $this->initFields_PostLoadPlatformImage();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_PostLoadPlatformImage(): void {
    \javax\microedition\lcdui\PostLoadPlatformImage::jclinit();
}

