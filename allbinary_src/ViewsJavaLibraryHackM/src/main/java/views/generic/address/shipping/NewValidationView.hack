// Generated Code Do Not Modify
namespace views\generic\address\shipping;

class NewValidationView extends \views\generic\address\shipping\ShippingAddressView implements \org\allbinary\logic\control\validate\ValidationComponentInterface {
    public static bool $jci_NewValidationView = false;

    public static function jclinit(): void {
        if (self::$jci_NewValidationView) {
            return;
        }
        self::$jci_NewValidationView = true;
    }

    public function initFields_NewValidationView(): this {
        return $this;
    }
    public function jinit_NewValidationView_1(dynamic $transformInfoInterface): this {
        $this->jinit_ShippingAddressView_1($transformInfoInterface);
        $this->initFields_NewValidationView();
        return $this;
    }
    public function isValid_0(): dynamic {
        $this->streetAddress = (new \org\allbinary\business\user\address\StreetAddress())->jinit_StreetAddress_0();
        return true;
    }
    public function validationInfo_0(): dynamic {
        return 'Please contact the administrator.';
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
function jclinit_NewValidationView(): void {
    \views\generic\address\shipping\NewValidationView::jclinit();
}

