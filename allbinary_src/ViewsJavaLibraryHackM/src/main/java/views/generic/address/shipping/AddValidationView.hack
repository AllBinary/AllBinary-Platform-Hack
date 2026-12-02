// Generated Code Do Not Modify
namespace views\generic\address\shipping;

class AddValidationView extends \views\generic\address\shipping\ShippingAddressView implements \org\allbinary\logic\control\validate\ValidationComponentInterface {
    public static bool $jci_AddValidationView = false;

    public static function jclinit(): void {
        if (self::$jci_AddValidationView) {
            return;
        }
        self::$jci_AddValidationView = true;
    }

    public function initFields_AddValidationView(): this {
        return $this;
    }
    public function jinit_AddValidationView_1(dynamic $transformInfoInterface): this {
        $this->jinit_ShippingAddressView_1($transformInfoInterface);
        $this->initFields_AddValidationView();
        return $this;
    }
    public function isValid_0(): dynamic {
        $this->streetAddress = (new \org\allbinary\business\user\address\StreetAddress())->jinit_StreetAddress_1($this->getRequest_0());
        if ((\JR::same($this->streetAddress->isValid_0(), false))) {
            return false;
        }
        return true;
    }
    public function validationInfo_0(): dynamic {
        return $this->streetAddress->validationInfo_0();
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
function jclinit_AddValidationView(): void {
    \views\generic\address\shipping\AddValidationView::jclinit();
}

