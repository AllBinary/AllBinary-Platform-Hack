// Generated Code Do Not Modify
namespace org\allbinary\platform\graphics;

class PlatformBitmapBase extends \java\lang\Object_ {
    public static bool $jci_PlatformBitmapBase = false;

    public static function jclinit(): void {
        if (self::$jci_PlatformBitmapBase) {
            return;
        }
        self::$jci_PlatformBitmapBase = true;
    }

    public function initFields_PlatformBitmapBase(): this {
        return $this;
    }

    public function jinit_PlatformBitmapBase_0(): this {
        $this->jinit_Object_0();
        $this->initFields_PlatformBitmapBase();
        return $this;
    }
    public function getImage_0(): dynamic {
        return \javax\microedition\lcdui\NullImage::$NULL_IMAGE;
    }
}

<<__DynamicallyCallable>>
function jclinit_PlatformBitmapBase(): void {
    \org\allbinary\platform\graphics\PlatformBitmapBase::jclinit();
}

