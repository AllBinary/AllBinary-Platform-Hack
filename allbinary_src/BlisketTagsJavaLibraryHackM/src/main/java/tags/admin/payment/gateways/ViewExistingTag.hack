// Generated Code Do Not Modify
namespace tags\admin\payment\gateways;

class ViewExistingTag extends \tags\StoreValidationTransformTag {
    public static bool $jci_ViewExistingTag = false;

    public static function jclinit(): void {
        if (self::$jci_ViewExistingTag) {
            return;
        }
        self::$jci_ViewExistingTag = true;
    }

    public function initFields_ViewExistingTag(): this {
        return $this;
    }
    public function jinit_ViewExistingTag_0(): this {
        $this->jinit_StoreValidationTransformTag_0();
        $this->initFields_ViewExistingTag();
        return $this;
    }
    public function doStartTag_0(): int {
        try {
            if (($this->getCommand_0() !== null)) {
                if ((\JV::compareTo_1($this->getCommand_0(), \org\allbinary\globals\GLOBALS2::$VIEW) == 0)) {
                    $this->setName_1('Validation User View');
                    $this->setObjectFile_1('views.admin.payment.gateways.SelectExistingValidationView');
                } else {
                    throw \JR::t((new \java\lang\Exception())->jinit_Exception_1(('No Such View Command: ' . \JR::str($this->getCommand_0()))));
                }
                return parent::doStartTag_0();
            }
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('Command Null'));
        } catch (\Throwable $jxN67386) {
            $jcN67386 = \JR::caught($jxN67386);
            if (($jcN67386 is \java\lang\Exception)) {
                $e = $jcN67386;
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendJspTagRedirect_2($this->pageContext, $e);
            return static::$SKIP_BODY;
            } else {
                throw $jxN67386;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_ViewExistingTag(): void {
    \tags\admin\payment\gateways\ViewExistingTag::jclinit();
}

