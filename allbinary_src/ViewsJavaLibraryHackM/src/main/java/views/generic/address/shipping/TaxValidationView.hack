// Generated Code Do Not Modify
namespace views\generic\address\shipping;

class TaxValidationView extends \views\generic\address\shipping\ShippingAddressView implements \org\allbinary\logic\control\validate\ValidationComponentInterface {
    public static bool $jci_TaxValidationView = false;

    public static function jclinit(): void {
        if (self::$jci_TaxValidationView) {
            return;
        }
        self::$jci_TaxValidationView = true;
    }

    public function initFields_TaxValidationView(): this {
        return $this;
    }
    public function jinit_TaxValidationView_1(dynamic $transformInfoInterface): this {
        $this->jinit_ShippingAddressView_1($transformInfoInterface);
        $this->initFields_TaxValidationView();
        return $this;
    }
    public function isValid_0(): dynamic {
        $billingAddressesEntity = (new \org\allbinary\data\tables\user\address\shipping\ShippingAddressesEntity())->jinit_ShippingAddressesEntity_1($this->getWeblisketSession_0()->getUserName_0());
        $streetAddressList = $billingAddressesEntity->get_0();
        if (($streetAddressList === null)) {
            return false;
        }
        $size = $streetAddressList->size_0();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $aStreetAddress = $streetAddressList->get_1($index);
            if ((\JS::compareTo_1($aStreetAddress->getName_0(), \org\allbinary\business\user\address\ShippingAddressData::$TAX) == 0)) {
                $this->streetAddress = $aStreetAddress;
                return true;
            }
        }
        return false;
    }
    public function validationInfo_0(): dynamic {
        return \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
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
function jclinit_TaxValidationView(): void {
    \views\generic\address\shipping\TaxValidationView::jclinit();
}

