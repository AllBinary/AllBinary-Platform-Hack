// Generated Code Do Not Modify
namespace org\allbinary\image;

class ImageCacheFactory extends \java\lang\Object_ {
    public static bool $jci_ImageCacheFactory = false;
    public static dynamic $IMAGE_CACHE = null;

    public static function jclinit(): void {
        if (self::$jci_ImageCacheFactory) {
            return;
        }
        self::$jci_ImageCacheFactory = true;
        self::$IMAGE_CACHE = (new \org\allbinary\image\ImageCache())->jinit_ImageCache_0();
    }

    public function initFields_ImageCacheFactory(): this {
        return $this;
    }

    public function jinit_ImageCacheFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ImageCacheFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$IMAGE_CACHE;
    }
    public static function init_0(): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_ImageCacheFactory(): void {
    \org\allbinary\image\ImageCacheFactory::jclinit();
}

