// Generated Code Do Not Modify
namespace org\allbinary\graphics\color;

class ColorCacheableFactory extends \java\lang\Object_ implements \org\allbinary\logic\util\cache\CacheableInterfaceFactoryInterface {
    public static bool $jci_ColorCacheableFactory = false;

    public static function jclinit(): void {
        if (self::$jci_ColorCacheableFactory) {
            return;
        }
        self::$jci_ColorCacheableFactory = true;
    }

    public function initFields_ColorCacheableFactory(): this {
        return $this;
    }
    public function jinit_ColorCacheableFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ColorCacheableFactory();
        return $this;
    }
    public function getInstance_1(dynamic $key): dynamic {
        return (new \org\allbinary\graphics\color\ColorCacheable())->jinit_ColorCacheable_1($key);
    }
}

<<__DynamicallyCallable>>
function jclinit_ColorCacheableFactory(): void {
    \org\allbinary\graphics\color\ColorCacheableFactory::jclinit();
}

