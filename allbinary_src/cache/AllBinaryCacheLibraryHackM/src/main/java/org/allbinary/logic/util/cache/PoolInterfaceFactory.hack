// Generated Code Do Not Modify
namespace org\allbinary\logic\util\cache;

class PoolInterfaceFactory extends \java\lang\Object_ {
    public static bool $jci_PoolInterfaceFactory = false;

    public static function jclinit(): void {
        if (self::$jci_PoolInterfaceFactory) {
            return;
        }
        self::$jci_PoolInterfaceFactory = true;
    }

    public function initFields_PoolInterfaceFactory(): this {
        return $this;
    }
    public function jinit_PoolInterfaceFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_PoolInterfaceFactory();
        return $this;
    }
    public static function getInstance_3(dynamic $cacheableInterfaceFactoryInterface, dynamic $poolType, dynamic $cachePolicy): dynamic {
        throw \JR::t((new \java\lang\Exception())->jinit_Exception_1(('No Such PoolType: ' . \JR::s($poolType->toString_0()))));
    }
}

<<__DynamicallyCallable>>
function jclinit_PoolInterfaceFactory(): void {
    \org\allbinary\logic\util\cache\PoolInterfaceFactory::jclinit();
}

