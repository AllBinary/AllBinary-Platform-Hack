// Generated Code Do Not Modify
namespace org\allbinary\logic\system\security\licensing;

class InApplicationPurchaseFactory extends \java\lang\Object_ {
    public static bool $jci_InApplicationPurchaseFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_InApplicationPurchaseFactory) {
            return;
        }
        self::$jci_InApplicationPurchaseFactory = true;
        self::$instance = (new \org\allbinary\logic\system\security\licensing\InApplicationPurchaseFactory())->jinit_InApplicationPurchaseFactory_0();
    }

    public function initFields_InApplicationPurchaseFactory(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_InApplicationPurchaseFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_InApplicationPurchaseFactory();
        return $this;
    }
    public function init_2(dynamic $anyType, dynamic $stateObject): void {
    }
    public function onCreate_2(dynamic $anyType, dynamic $stateObject): void {
    }
    public function onStart_0(): void {
    }
    public function onResult_3(int $requestCode, int $resultCode, dynamic $data): void {
    }
    public function onSaveState_1(dynamic $anyType): void {
    }
    public function onStop_0(): void {
    }
    public function onDestroy_0(): void {
    }
    public function purchase_1(dynamic $lockableFeature): void {
    }
    public function isPurchased_1(dynamic $lockableFeature): bool {
        return false;
    }
    public function add_1(dynamic $lockableFeature): void {
    }
    public function getUserName_0(): dynamic {
        return \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
    }
    public function isEnabled_0(): bool {
        return false;
    }
}

<<__DynamicallyCallable>>
function jclinit_InApplicationPurchaseFactory(): void {
    \org\allbinary\logic\system\security\licensing\InApplicationPurchaseFactory::jclinit();
}

