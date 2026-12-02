// Generated Code Do Not Modify
namespace org\allbinary\business\user\modules\admin\store\order\review;

class ReviewOrderStoreAdminUserFactory extends \java\lang\Object_ implements \org\allbinary\business\user\UserFactoryInterface {
    public static bool $jci_ReviewOrderStoreAdminUserFactory = false;

    public static function jclinit(): void {
        if (self::$jci_ReviewOrderStoreAdminUserFactory) {
            return;
        }
        self::$jci_ReviewOrderStoreAdminUserFactory = true;
    }

    public function initFields_ReviewOrderStoreAdminUserFactory(): this {
        return $this;
    }
    public function jinit_ReviewOrderStoreAdminUserFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ReviewOrderStoreAdminUserFactory();
        return $this;
    }
    public function getInstance_0(): dynamic {
        return (new \org\allbinary\business\user\modules\admin\store\order\review\ReviewOrderStoreAdminUser())->jinit_ReviewOrderStoreAdminUser_0();
    }
    public function getInstance_1(dynamic $hashMap): dynamic {
        return (new \org\allbinary\business\user\modules\admin\store\order\review\ReviewOrderStoreAdminUser())->jinit_ReviewOrderStoreAdminUser_1($hashMap);
    }
}

<<__DynamicallyCallable>>
function jclinit_ReviewOrderStoreAdminUserFactory(): void {
    \org\allbinary\business\user\modules\admin\store\order\review\ReviewOrderStoreAdminUserFactory::jclinit();
}

