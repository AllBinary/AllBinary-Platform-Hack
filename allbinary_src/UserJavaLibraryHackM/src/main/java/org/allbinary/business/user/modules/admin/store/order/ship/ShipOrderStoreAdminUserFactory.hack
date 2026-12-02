// Generated Code Do Not Modify
namespace org\allbinary\business\user\modules\admin\store\order\ship;

class ShipOrderStoreAdminUserFactory extends \java\lang\Object_ implements \org\allbinary\business\user\UserFactoryInterface {
    public static bool $jci_ShipOrderStoreAdminUserFactory = false;

    public static function jclinit(): void {
        if (self::$jci_ShipOrderStoreAdminUserFactory) {
            return;
        }
        self::$jci_ShipOrderStoreAdminUserFactory = true;
    }

    public function initFields_ShipOrderStoreAdminUserFactory(): this {
        return $this;
    }
    public function jinit_ShipOrderStoreAdminUserFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ShipOrderStoreAdminUserFactory();
        return $this;
    }
    public function getInstance_0(): dynamic {
        return (new \org\allbinary\business\user\modules\admin\store\order\ship\ShipOrderStoreAdminUser())->jinit_ShipOrderStoreAdminUser_0();
    }
    public function getInstance_1(dynamic $hashMap): dynamic {
        return (new \org\allbinary\business\user\modules\admin\store\order\ship\ShipOrderStoreAdminUser())->jinit_ShipOrderStoreAdminUser_1($hashMap);
    }
}

<<__DynamicallyCallable>>
function jclinit_ShipOrderStoreAdminUserFactory(): void {
    \org\allbinary\business\user\modules\admin\store\order\ship\ShipOrderStoreAdminUserFactory::jclinit();
}

