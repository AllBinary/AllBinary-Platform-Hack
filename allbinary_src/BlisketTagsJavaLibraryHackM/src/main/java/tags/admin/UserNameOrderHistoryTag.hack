// Generated Code Do Not Modify
namespace tags\admin;

class UserNameOrderHistoryTag extends \tags\StoreValidationTransformTag {
    public dynamic $status = null;
    public static bool $jci_UserNameOrderHistoryTag = false;

    public static function jclinit(): void {
        if (self::$jci_UserNameOrderHistoryTag) {
            return;
        }
        self::$jci_UserNameOrderHistoryTag = true;
    }

    public function initFields_UserNameOrderHistoryTag(): this {
        return $this;
    }
    public function jinit_UserNameOrderHistoryTag_0(): this {
        $this->jinit_StoreValidationTransformTag_0();
        $this->initFields_UserNameOrderHistoryTag();
        return $this;
    }
    public function setStatus_1(dynamic $value): void {
        $this->status = $value;
    }
    public function doStartTag_0(): int {
        try {
            $this->setName_1('Range Order History View');
            $this->setObjectFile_1('views.admin.orderhistory.UserNameOrderHistoryView');
            if (($this->getCommand_0() !== null)) {
                if ((\JV::compareTo_1($this->getCommand_0(), \org\allbinary\globals\GLOBALS2::$VIEW) == 0)) {
                } else {
                    throw \JR::t((new \java\lang\Exception())->jinit_Exception_1(('No Such View Command: ' . \JR::str($this->getCommand_0()))));
                }
                return parent::doStartTag_0();
            }
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('Command Null'));
        } catch (\Throwable $jxN67511) {
            $jcN67511 = \JR::caught($jxN67511);
            if (($jcN67511 is \java\lang\Exception)) {
                $e = $jcN67511;
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendJspTagRedirect_2($this->pageContext, $e);
            return static::$SKIP_BODY;
            } else {
                throw $jxN67511;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_UserNameOrderHistoryTag(): void {
    \tags\admin\UserNameOrderHistoryTag::jclinit();
}

