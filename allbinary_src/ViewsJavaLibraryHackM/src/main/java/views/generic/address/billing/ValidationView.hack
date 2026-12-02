// Generated Code Do Not Modify
namespace views\generic\address\billing;

class ValidationView extends \views\generic\address\billing\BillingAddressesView implements \org\allbinary\logic\control\validate\ValidationComponentInterface {
    public static bool $jci_ValidationView = false;

    public static function jclinit(): void {
        if (self::$jci_ValidationView) {
            return;
        }
        self::$jci_ValidationView = true;
    }

    public function initFields_ValidationView(): this {
        return $this;
    }
    public function jinit_ValidationView_1(dynamic $transformInfoInterface): this {
        $this->jinit_BillingAddressesView_1($transformInfoInterface);
        $this->initFields_ValidationView();
        return $this;
    }
    public function isValid_0(): dynamic {
        $billingAddressesEntity = (new \org\allbinary\data\tables\user\address\billing\BillingAddressesEntity())->jinit_BillingAddressesEntity_1($this->getWeblisketSession_0()->getUserName_0());
        $this->streetAddresses = $billingAddressesEntity->get_0();
        if (($this->streetAddresses === null)) {
            return false;
        }
        if (($this->streetAddresses->size_0() < 1)) {
            return false;
        }
        return true;
    }
    public function validationInfo_0(): dynamic {
        return 'No Billing Addresses to display.<br />';
    }
    public function toValidationInfoDoc_0(): dynamic {
        return null;
    }
    public function toValidationInfoNode_1(dynamic $document): dynamic {
        return null;
    }
    public function getTransformInfoInterface_0(): dynamic {
        return parent::getTransformInfoInterface_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_ValidationView(): void {
    \views\generic\address\billing\ValidationView::jclinit();
}

