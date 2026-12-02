// Generated Code Do Not Modify
namespace tags\generic\address\billing;

class BillingAddressTag extends \tags\StoreValidationTransformTag {
    public static bool $jci_BillingAddressTag = false;

    public static function jclinit(): void {
        if (self::$jci_BillingAddressTag) {
            return;
        }
        self::$jci_BillingAddressTag = true;
    }

    public function initFields_BillingAddressTag(): this {
        return $this;
    }
    public function jinit_BillingAddressTag_0(): this {
        $this->jinit_StoreValidationTransformTag_0();
        $this->initFields_BillingAddressTag();
        return $this;
    }
    public function doStartTag_0(): int {
        try {
            if (($this->getCommand_0() !== null)) {
                if ((\JV::compareTo_1($this->getCommand_0(), \org\allbinary\globals\GLOBALS2::$VIEW) == 0)) {
                    $this->setName_1('Basic Billing Address View');
                    $this->setObjectFile_1('views.generic.address.billing.ValidationView');
                } else if ((\JV::compareTo_1($this->getCommand_0(), \org\allbinary\globals\GLOBALS2::$EDIT) == 0)) {
                    $this->setName_1('Basic Billing Address View');
                    $this->setObjectFile_1('views.generic.address.billing.EditValidationView');
                } else if ((\JV::compareTo_1($this->getCommand_0(), \org\allbinary\globals\GLOBALS2::$NEW) == 0)) {
                    $this->setName_1('Basic Billing Address View');
                    $this->setObjectFile_1('views.generic.address.billing.NewValidationView');
                } else if ((\JV::compareTo_1($this->getCommand_0(), $this->commonStrings->INSERT) == 0)) {
                    $this->setName_1('Basic Billing Address View');
                    $this->setObjectFile_1('views.generic.address.billing.AddValidationView');
                } else if ((\JV::compareTo_1($this->getCommand_0(), $this->commonStrings->DELETE) == 0)) {
                    $this->setName_1('Basic Billing Address View');
                    $this->setObjectFile_1('views.generic.address.billing.DeleteValidationView');
                } else if ((\JV::compareTo_1($this->getCommand_0(), \org\allbinary\business\user\address\BillingAddressData::$SELECT) == 0)) {
                    $this->setName_1('Basic Billing Address View');
                    $this->setObjectFile_1('views.generic.address.billing.SelectValidationView');
                } else if ((\JV::compareTo_1($this->getCommand_0(), \org\allbinary\business\user\address\BillingAddressData::$SETTOSHIPPINGADDRESS) == 0)) {
                    $this->setName_1('Basic Billing Address View');
                    $this->setObjectFile_1('views.generic.address.billing.SetValidationView');
                } else {
                    throw \JR::t((new \java\lang\Exception())->jinit_Exception_1(('No Such View Command: ' . \JR::str($this->getCommand_0()))));
                }
                return parent::doStartTag_0();
            }
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('Command Null'));
        } catch (\Throwable $jxN67863) {
            $jcN67863 = \JR::caught($jxN67863);
            if (($jcN67863 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN67863;
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendJspTagLicensingRedirect_2($this->pageContext, $e);
            return static::$SKIP_BODY;
            } else if (($jcN67863 is \java\lang\Exception)) {
                $e = $jcN67863;
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendJspTagRedirect_2($this->pageContext, $e);
            return static::$SKIP_BODY;
            } else {
                throw $jxN67863;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_BillingAddressTag(): void {
    \tags\generic\address\billing\BillingAddressTag::jclinit();
}

