// Generated Code Do Not Modify
namespace org\allbinary\business\user\modules\admin\store;

class StoreAdminUserFactory extends \java\lang\Object_ implements \org\allbinary\business\user\UserFactoryInterface {
    public static bool $jci_StoreAdminUserFactory = false;

    public static function jclinit(): void {
        if (self::$jci_StoreAdminUserFactory) {
            return;
        }
        self::$jci_StoreAdminUserFactory = true;
    }

    public function initFields_StoreAdminUserFactory(): this {
        return $this;
    }
    public function jinit_StoreAdminUserFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_StoreAdminUserFactory();
        return $this;
    }
    public function getInstance_0(): dynamic {
        return (new \org\allbinary\business\user\modules\admin\store\StoreAdminUser())->jinit_StoreAdminUser_0();
    }
    public function getInstance_1(dynamic $hashMap): dynamic {
        return (new \org\allbinary\business\user\modules\admin\store\StoreAdminUser())->jinit_StoreAdminUser_1($hashMap);
    }
}

<<__DynamicallyCallable>>
function jclinit_StoreAdminUserFactory(): void {
    \org\allbinary\business\user\modules\admin\store\StoreAdminUserFactory::jclinit();
}

