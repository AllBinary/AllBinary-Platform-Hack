// Generated Code Do Not Modify
namespace org\allbinary\logic\system\security\licensing;

class ThirdPartyInApplicationPurchase extends \java\lang\Object_ implements \org\allbinary\logic\system\security\licensing\ThirdPartyInApplicationPurchaseInterface {
    public static bool $jci_ThirdPartyInApplicationPurchase = false;

    public static function jclinit(): void {
        if (self::$jci_ThirdPartyInApplicationPurchase) {
            return;
        }
        self::$jci_ThirdPartyInApplicationPurchase = true;
    }

    public function initFields_ThirdPartyInApplicationPurchase(): this {
        return $this;
    }

    public function jinit_ThirdPartyInApplicationPurchase_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ThirdPartyInApplicationPurchase();
        return $this;
    }
    public function isPurchased_1(dynamic $lockableFeature): bool {
        return false;
    }
    public function onCreate_2(dynamic $anyType, dynamic $stateObject): void {
    }
    public function onDestroy_0(): void {
    }
    public function onStart_0(): void {
    }
    public function onActivityResult_3(int $requestCode, int $resultCode, dynamic $dataObject): void {
    }
    public function onSaveInstanceState_1(dynamic $anyType): void {
    }
    public function onStop_0(): void {
    }
    public function requestPurchase_1(dynamic $lockableFeature): void {
    }
    public function requestReceipts_0(): void {
    }
    public function add_1(dynamic $lockableFeature): void {
    }
    public function getUserName_0(): dynamic {
        return \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
    }
    public function isEnabled_0(): bool {
        return false;
    }
    public function requestProducts_0(): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_ThirdPartyInApplicationPurchase(): void {
    \org\allbinary\logic\system\security\licensing\ThirdPartyInApplicationPurchase::jclinit();
}

