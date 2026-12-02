// Generated Code Do Not Modify
namespace views\generic\address\shipping;

class SetValidationView extends \views\generic\address\shipping\ShippingAddressView implements \org\allbinary\logic\control\validate\ValidationComponentInterface {
    public static bool $jci_SetValidationView = false;

    public static function jclinit(): void {
        if (self::$jci_SetValidationView) {
            return;
        }
        self::$jci_SetValidationView = true;
    }

    public function initFields_SetValidationView(): this {
        return $this;
    }
    public function jinit_SetValidationView_1(dynamic $transformInfoInterface): this {
        $this->jinit_ShippingAddressView_1($transformInfoInterface);
        $this->initFields_SetValidationView();
        return $this;
    }
    public function isValid_0(): dynamic {
        return true;
    }
    public function validationInfo_0(): dynamic {
        return \org\allbinary\globals\MESSAGES::$CONTACTADMIN;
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
function jclinit_SetValidationView(): void {
    \views\generic\address\shipping\SetValidationView::jclinit();
}

