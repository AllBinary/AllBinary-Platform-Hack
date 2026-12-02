// Generated Code Do Not Modify
namespace views\generic\address\shipping;

class UpdateValidationView extends \views\generic\address\shipping\ShippingAddressView implements \org\allbinary\logic\control\validate\ValidationComponentInterface {
    public static bool $jci_UpdateValidationView = false;

    public static function jclinit(): void {
        if (self::$jci_UpdateValidationView) {
            return;
        }
        self::$jci_UpdateValidationView = true;
    }

    public function initFields_UpdateValidationView(): this {
        return $this;
    }
    public function jinit_UpdateValidationView_1(dynamic $transformInfoInterface): this {
        $this->jinit_ShippingAddressView_1($transformInfoInterface);
        $this->initFields_UpdateValidationView();
        return $this;
    }
    public function isValid_0(): dynamic {
        $this->streetAddress = (new \org\allbinary\business\user\address\StreetAddress())->jinit_StreetAddress_1($this->getRequest_0());
        if ((\JR::same($this->streetAddress->isValid_0(), false))) {
            return false;
        }
        return $this->streetAddress->isValid_0();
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
function jclinit_UpdateValidationView(): void {
    \views\generic\address\shipping\UpdateValidationView::jclinit();
}

