// Generated Code Do Not Modify
namespace org\allbinary\logic\util\cache;

class PoolTypeFactory extends \java\lang\Object_ {
    public dynamic $VECTOR_POOL = null;
    public static bool $jci_PoolTypeFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_PoolTypeFactory) {
            return;
        }
        self::$jci_PoolTypeFactory = true;
        self::$instance = (new \org\allbinary\logic\util\cache\PoolTypeFactory())->jinit_PoolTypeFactory_0();
    }

    public function initFields_PoolTypeFactory(): this {
        $this->VECTOR_POOL = (new \org\allbinary\logic\util\cache\PoolType())->jinit_PoolType_1(\org\allbinary\logic\util\cache\CacheTypeFactory::getInstance_0()->NO_CACHE);
        return $this;
    }

    public function jinit_PoolTypeFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_PoolTypeFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_PoolTypeFactory(): void {
    \org\allbinary\logic\util\cache\PoolTypeFactory::jclinit();
}

