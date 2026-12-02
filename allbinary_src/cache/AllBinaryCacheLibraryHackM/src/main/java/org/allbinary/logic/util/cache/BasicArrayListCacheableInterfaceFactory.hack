// Generated Code Do Not Modify
namespace org\allbinary\logic\util\cache;

class BasicArrayListCacheableInterfaceFactory extends \java\lang\Object_ implements \org\allbinary\logic\util\cache\CacheableInterfaceFactoryInterface {
    public static bool $jci_BasicArrayListCacheableInterfaceFactory = false;

    public static function jclinit(): void {
        if (self::$jci_BasicArrayListCacheableInterfaceFactory) {
            return;
        }
        self::$jci_BasicArrayListCacheableInterfaceFactory = true;
    }

    public function initFields_BasicArrayListCacheableInterfaceFactory(): this {
        return $this;
    }

    public function jinit_BasicArrayListCacheableInterfaceFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_BasicArrayListCacheableInterfaceFactory();
        return $this;
    }
    public function getInstance_1(dynamic $key): dynamic {
        return (new \org\allbinary\logic\util\cache\BasicArrayListCacheable())->jinit_BasicArrayListCacheable_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicArrayListCacheableInterfaceFactory(): void {
    \org\allbinary\logic\util\cache\BasicArrayListCacheableInterfaceFactory::jclinit();
}

