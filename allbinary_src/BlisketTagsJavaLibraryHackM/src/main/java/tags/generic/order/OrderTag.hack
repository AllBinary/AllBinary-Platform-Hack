// Generated Code Do Not Modify
namespace tags\generic\order;

class OrderTag extends \tags\StoreValidationTransformTag {
    public static bool $jci_OrderTag = false;

    public static function jclinit(): void {
        if (self::$jci_OrderTag) {
            return;
        }
        self::$jci_OrderTag = true;
    }

    public function initFields_OrderTag(): this {
        return $this;
    }
    public function jinit_OrderTag_0(): this {
        $this->jinit_StoreValidationTransformTag_0();
        $this->initFields_OrderTag();
        return $this;
    }
    public function doStartTag_0(): int {
        try {
            $this->setName_1('Basic Order View');
            $this->setObjectFile_1('views.generic.order.ValidationView');
            if (($this->getCommand_0() !== null)) {
                if ((\JV::compareTo_1($this->getCommand_0(), \org\allbinary\globals\GLOBALS2::$VIEW) == 0)) {
                } else {
                    throw \JR::t((new \java\lang\Exception())->jinit_Exception_1(('No Such View Command: ' . \JR::str($this->getCommand_0()))));
                }
                return parent::doStartTag_0();
            }
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('Command Null'));
        } catch (\Throwable $jxN67430) {
            $jcN67430 = \JR::caught($jxN67430);
            if (($jcN67430 is \java\lang\Exception)) {
                $e = $jcN67430;
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendJspTagRedirect_2($this->pageContext, $e);
            return static::$SKIP_BODY;
            } else {
                throw $jxN67430;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_OrderTag(): void {
    \tags\generic\order\OrderTag::jclinit();
}

