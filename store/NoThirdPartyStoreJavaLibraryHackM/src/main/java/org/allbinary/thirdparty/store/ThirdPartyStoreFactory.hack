// Generated Code Do Not Modify
namespace org\allbinary\thirdparty\store;

class ThirdPartyStoreFactory extends \java\lang\Object_ {
    public static bool $jci_ThirdPartyStoreFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_ThirdPartyStoreFactory) {
            return;
        }
        self::$jci_ThirdPartyStoreFactory = true;
        self::$instance = (new \org\allbinary\thirdparty\store\NoThirdPartyStore())->jinit_NoThirdPartyStore_0();
    }

    public function initFields_ThirdPartyStoreFactory(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_ThirdPartyStoreFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ThirdPartyStoreFactory();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_ThirdPartyStoreFactory(): void {
    \org\allbinary\thirdparty\store\ThirdPartyStoreFactory::jclinit();
}

