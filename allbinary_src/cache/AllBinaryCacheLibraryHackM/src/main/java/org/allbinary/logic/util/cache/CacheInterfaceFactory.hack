// Generated Code Do Not Modify
namespace org\allbinary\logic\util\cache;

class CacheInterfaceFactory extends \java\lang\Object_ {
    public static bool $jci_CacheInterfaceFactory = false;

    public static function jclinit(): void {
        if (self::$jci_CacheInterfaceFactory) {
            return;
        }
        self::$jci_CacheInterfaceFactory = true;
    }

    public function initFields_CacheInterfaceFactory(): this {
        return $this;
    }
    public function jinit_CacheInterfaceFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_CacheInterfaceFactory();
        return $this;
    }
    public static function getInstance_2(dynamic $cacheType, dynamic $cachePolicy): dynamic {
        throw \JR::t((new \java\lang\Exception())->jinit_Exception_1(('No such ' . \JR::s($cacheType->toString_0()))));
    }
}

<<__DynamicallyCallable>>
function jclinit_CacheInterfaceFactory(): void {
    \org\allbinary\logic\util\cache\CacheInterfaceFactory::jclinit();
}

