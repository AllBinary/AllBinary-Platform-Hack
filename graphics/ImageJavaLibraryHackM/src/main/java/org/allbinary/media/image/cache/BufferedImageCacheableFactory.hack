// Generated Code Do Not Modify
namespace org\allbinary\media\image\cache;

class BufferedImageCacheableFactory extends \java\lang\Object_ implements \org\allbinary\logic\util\cache\CacheableInterfaceFactoryInterface {
    public static bool $jci_BufferedImageCacheableFactory = false;

    public static function jclinit(): void {
        if (self::$jci_BufferedImageCacheableFactory) {
            return;
        }
        self::$jci_BufferedImageCacheableFactory = true;
    }

    public function initFields_BufferedImageCacheableFactory(): this {
        return $this;
    }
    public function jinit_BufferedImageCacheableFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_BufferedImageCacheableFactory();
        return $this;
    }
    public function getInstance_1(dynamic $key): dynamic {
        return (new \org\allbinary\media\image\cache\BufferedImageCacheable())->jinit_BufferedImageCacheable_1($key);
    }
}

<<__DynamicallyCallable>>
function jclinit_BufferedImageCacheableFactory(): void {
    \org\allbinary\media\image\cache\BufferedImageCacheableFactory::jclinit();
}

