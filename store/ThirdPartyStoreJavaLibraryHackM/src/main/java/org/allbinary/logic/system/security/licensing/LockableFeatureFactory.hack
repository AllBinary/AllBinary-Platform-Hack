// Generated Code Do Not Modify
namespace org\allbinary\logic\system\security\licensing;

class LockableFeatureFactory extends \java\lang\Object_ {
    public dynamic $list = null;
    public static bool $jci_LockableFeatureFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_LockableFeatureFactory) {
            return;
        }
        self::$jci_LockableFeatureFactory = true;
        self::$instance = (new \org\allbinary\logic\system\security\licensing\LockableFeatureFactory())->jinit_LockableFeatureFactory_0();
    }

    public function initFields_LockableFeatureFactory(): this {
        $this->list = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        return $this;
    }

    public function jinit_LockableFeatureFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_LockableFeatureFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function getList_0(): dynamic {
        return $this->list;
    }
}

<<__DynamicallyCallable>>
function jclinit_LockableFeatureFactory(): void {
    \org\allbinary\logic\system\security\licensing\LockableFeatureFactory::jclinit();
}

