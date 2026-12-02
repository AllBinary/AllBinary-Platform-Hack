// Generated Code Do Not Modify
namespace tags\generic\payment;

class PaymentTag extends \tags\StoreValidationTransformTag {
    public static bool $jci_PaymentTag = false;

    public static function jclinit(): void {
        if (self::$jci_PaymentTag) {
            return;
        }
        self::$jci_PaymentTag = true;
    }

    public function initFields_PaymentTag(): this {
        return $this;
    }
    public function jinit_PaymentTag_0(): this {
        $this->jinit_StoreValidationTransformTag_0();
        $this->initFields_PaymentTag();
        return $this;
    }
    public function doStartTag_0(): int {
        try {
            $this->setName_1('Basic Payment View');
            $this->setObjectFile_1('views.generic.payment.ValidationView');
            if (($this->getCommand_0() !== null)) {
                if ((((\JV::compareTo_1($this->getCommand_0(), \org\allbinary\business\user\commerce\money\payment\PaymentData::$VIEW) == 0) || (\JV::compareTo_1($this->getCommand_0(), \org\allbinary\business\user\commerce\money\payment\PaymentData::$CHANGE) == 0)) || (\JV::compareTo_1($this->getCommand_0(), \org\allbinary\business\user\commerce\money\payment\PaymentData::$ADDNEW) == 0))) {
                } else if ((\JV::compareTo_1($this->getCommand_0(), $this->commonStrings->INSERT) == 0)) {
                } else if ((\JV::compareTo_1($this->getCommand_0(), $this->commonStrings->DELETE) == 0)) {
                    return $this->EVAL_BODY_INCLUDE;
                } else if ((\JV::compareTo_1($this->getCommand_0(), \org\allbinary\business\user\commerce\money\payment\PaymentData::$SELECT) == 0)) {
                    return $this->EVAL_BODY_INCLUDE;
                } else {
                    throw \JR::t((new \java\lang\Exception())->jinit_Exception_1(('No Such View Command: ' . \JR::str($this->getCommand_0()))));
                }
                return parent::doStartTag_0();
            }
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('Command Null'));
        } catch (\Throwable $jxN67533) {
            $jcN67533 = \JR::caught($jxN67533);
            if (($jcN67533 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN67533;
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendJspTagLicensingRedirect_2($this->pageContext, $e);
            return static::$SKIP_BODY;
            } else if (($jcN67533 is \java\lang\Exception)) {
                $e = $jcN67533;
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendJspTagRedirect_2($this->pageContext, $e);
            return static::$SKIP_BODY;
            } else {
                throw $jxN67533;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_PaymentTag(): void {
    \tags\generic\payment\PaymentTag::jclinit();
}

