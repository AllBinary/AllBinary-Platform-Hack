// Generated Code Do Not Modify
namespace tags\generic\address\shipping;

class ShippingAddressTag extends \tags\StoreValidationTransformTag {
    public dynamic $value = null;
    public static bool $jci_ShippingAddressTag = false;

    public static function jclinit(): void {
        if (self::$jci_ShippingAddressTag) {
            return;
        }
        self::$jci_ShippingAddressTag = true;
    }

    public function initFields_ShippingAddressTag(): this {
        return $this;
    }
    public function jinit_ShippingAddressTag_0(): this {
        $this->jinit_StoreValidationTransformTag_0();
        $this->initFields_ShippingAddressTag();
        return $this;
    }
    public function doStartTag_0(): int {
        try {
            if (($this->getCommand_0() !== null)) {
                if ((\JV::compareTo_1($this->getCommand_0(), \org\allbinary\globals\GLOBALS2::$VIEW) == 0)) {
                    $this->setName_1('Basic Shipping Address View');
                    $this->setObjectFile_1('views.generic.address.shipping.ViewShippingAddressesView');
                } else if ((\JV::compareTo_1($this->getCommand_0(), \org\allbinary\globals\GLOBALS2::$EDIT) == 0)) {
                    $this->setName_1('Basic Shipping Address View');
                    $this->setObjectFile_1('views.generic.address.shipping.EditShippingAddressesView');
                } else if ((\JV::compareTo_1($this->getCommand_0(), \org\allbinary\globals\GLOBALS2::$NEW) == 0)) {
                    $this->setName_1('Basic Shipping Address View');
                    $this->setObjectFile_1('views.generic.address.shipping.NewShippingAddressesView');
                } else if ((\JV::compareTo_1($this->getCommand_0(), $this->commonStrings->INSERT) == 0)) {
                    $this->setName_1('Basic Shipping Address View');
                    $this->setObjectFile_1('views.generic.address.shipping.AddShippingAddressesView');
                } else if ((\JV::compareTo_1($this->getCommand_0(), $this->commonStrings->DELETE) == 0)) {
                    $this->setName_1('Basic Shipping Address View');
                    $this->setObjectFile_1('views.generic.address.shipping.DeleteShippingAddressesView');
                } else if ((\JV::compareTo_1($this->getCommand_0(), \org\allbinary\business\user\address\ShippingAddressData::$SELECT) == 0)) {
                    $this->setName_1('Basic Shipping Address View');
                    $this->setObjectFile_1('views.generic.address.shipping.SelectShippingAddressesView');
                } else if ((\JV::compareTo_1($this->getCommand_0(), \org\allbinary\business\user\address\ShippingAddressData::$SETTOBILLINGADDRESS) == 0)) {
                    $this->setName_1('Basic Shipping Address View');
                    $this->setObjectFile_1('views.generic.address.shipping.SetShippingAddressesView');
                } else {
                    throw \JR::t((new \java\lang\Exception())->jinit_Exception_1(('No Such View Command: ' . \JR::str($this->getCommand_0()))));
                }
                return parent::doStartTag_0();
            }
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('Command Null'));
        } catch (\Throwable $jxN67884) {
            $jcN67884 = \JR::caught($jxN67884);
            if (($jcN67884 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN67884;
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendJspTagLicensingRedirect_2($this->pageContext, $e);
            return static::$SKIP_BODY;
            } else if (($jcN67884 is \java\lang\Exception)) {
                $e = $jcN67884;
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendJspTagRedirect_2($this->pageContext, $e);
            return static::$SKIP_BODY;
            } else {
                throw $jxN67884;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_ShippingAddressTag(): void {
    \tags\generic\address\shipping\ShippingAddressTag::jclinit();
}

