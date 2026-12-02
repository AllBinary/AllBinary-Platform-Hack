// Generated Code Do Not Modify
namespace org\allbinary\image\opengles;

class OpenGLImageCacheFactory extends \java\lang\Object_ {
    public static bool $jci_OpenGLImageCacheFactory = false;
    public static dynamic $IMAGE_CACHE = null;

    public static function jclinit(): void {
        if (self::$jci_OpenGLImageCacheFactory) {
            return;
        }
        self::$jci_OpenGLImageCacheFactory = true;
        self::$IMAGE_CACHE = (new \org\allbinary\image\opengles\OpenGLImageCache())->jinit_OpenGLImageCache_0();
    }

    public function initFields_OpenGLImageCacheFactory(): this {
        return $this;
    }

    public function jinit_OpenGLImageCacheFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_OpenGLImageCacheFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$IMAGE_CACHE;
    }
    public static function init_0(): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_OpenGLImageCacheFactory(): void {
    \org\allbinary\image\opengles\OpenGLImageCacheFactory::jclinit();
}

