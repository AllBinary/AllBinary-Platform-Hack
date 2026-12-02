// Generated Code Do Not Modify
namespace org\allbinary\platform\graphics;

class PlatformBitmapBase extends \java\lang\Object_ {
    public int $alpha = 0;
    public dynamic $basicColor = null;
    public static bool $jci_PlatformBitmapBase = false;
    public static dynamic $NULL_PLATFORM_BITMAP_BASE = null;

    public static function jclinit(): void {
        if (self::$jci_PlatformBitmapBase) {
            return;
        }
        self::$jci_PlatformBitmapBase = true;
        self::$NULL_PLATFORM_BITMAP_BASE = (new \org\allbinary\platform\graphics\PlatformBitmapBase())->jinit_PlatformBitmapBase_0();
    }

    public function initFields_PlatformBitmapBase(): this {
        $this->alpha = 255;
        $this->basicColor = \org\allbinary\graphics\color\BasicColorFactory::getInstance_0()->NULL_COLOR;
        return $this;
    }

    public function jinit_PlatformBitmapBase_0(): this {
        $this->jinit_Object_0();
        $this->initFields_PlatformBitmapBase();
        return $this;
    }
    public function getWidth_0(): int {
        return 0;
    }
    public function getHeight_0(): int {
        return 0;
    }
    public function getImage_0(): dynamic {
        return \javax\microedition\lcdui\NullImage::$NULL_IMAGE;
    }
}

<<__DynamicallyCallable>>
function jclinit_PlatformBitmapBase(): void {
    \org\allbinary\platform\graphics\PlatformBitmapBase::jclinit();
}

