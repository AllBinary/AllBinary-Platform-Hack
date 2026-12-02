// Generated Code Do Not Modify
namespace tags\generic\basket;

class MiniBasketTag extends \tags\StoreValidationTransformTag {
    public static bool $jci_MiniBasketTag = false;

    public static function jclinit(): void {
        if (self::$jci_MiniBasketTag) {
            return;
        }
        self::$jci_MiniBasketTag = true;
    }

    public function initFields_MiniBasketTag(): this {
        return $this;
    }
    public function jinit_MiniBasketTag_0(): this {
        $this->jinit_StoreValidationTransformTag_0();
        $this->initFields_MiniBasketTag();
        return $this;
    }
    public function doStartTag_0(): int {
        try {
            $this->setName_1('Mini Basket View');
            $this->setObjectFile_1('views.generic.basket.mini.ValidationView');
            if (($this->getCommand_0() !== null)) {
                if ((\JV::compareTo_1($this->getCommand_0(), \org\allbinary\globals\GLOBALS2::$VIEW) == 0)) {
                } else {
                    throw \JR::t((new \java\lang\Exception())->jinit_Exception_1(('No Such View Command: ' . \JR::str($this->getCommand_0()))));
                }
                return parent::doStartTag_0();
            }
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('Command Null'));
        } catch (\Throwable $jxN67440) {
            $jcN67440 = \JR::caught($jxN67440);
            if (($jcN67440 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN67440;
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendJspTagLicensingRedirect_2($this->pageContext, $e);
            return static::$SKIP_BODY;
            } else if (($jcN67440 is \java\lang\Exception)) {
                $e = $jcN67440;
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendJspTagRedirect_2($this->pageContext, $e);
            return static::$SKIP_BODY;
            } else {
                throw $jxN67440;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_MiniBasketTag(): void {
    \tags\generic\basket\MiniBasketTag::jclinit();
}

