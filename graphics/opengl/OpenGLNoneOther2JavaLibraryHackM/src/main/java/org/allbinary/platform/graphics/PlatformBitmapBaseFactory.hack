// Generated Code Do Not Modify
namespace org\allbinary\platform\graphics;

class PlatformBitmapBaseFactory extends \java\lang\Object_ {
    public static bool $jci_PlatformBitmapBaseFactory = false;
    public static dynamic $NULL_PLATFORM_BITMAP_BASE_FACTORY = null;

    public static function jclinit(): void {
        if (self::$jci_PlatformBitmapBaseFactory) {
            return;
        }
        self::$jci_PlatformBitmapBaseFactory = true;
        self::$NULL_PLATFORM_BITMAP_BASE_FACTORY = (new \org\allbinary\platform\graphics\PlatformBitmapBaseFactory())->jinit_PlatformBitmapBaseFactory_0();
    }

    public function initFields_PlatformBitmapBaseFactory(): this {
        return $this;
    }

    public function jinit_PlatformBitmapBaseFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_PlatformBitmapBaseFactory();
        return $this;
    }
    public function createBitmap_1(dynamic $image): dynamic {
        return \org\allbinary\platform\graphics\PlatformBitmapBase::$NULL_PLATFORM_BITMAP_BASE;
    }
}

<<__DynamicallyCallable>>
function jclinit_PlatformBitmapBaseFactory(): void {
    \org\allbinary\platform\graphics\PlatformBitmapBaseFactory::jclinit();
}

