// Generated Code Do Not Modify
namespace tags\admin;

class DateRangeOrderHistoryTag extends \tags\StoreValidationTransformTag {
    public dynamic $logUtil = null;
    public dynamic $status = null;
    public static bool $jci_DateRangeOrderHistoryTag = false;

    public static function jclinit(): void {
        if (self::$jci_DateRangeOrderHistoryTag) {
            return;
        }
        self::$jci_DateRangeOrderHistoryTag = true;
    }

    public function initFields_DateRangeOrderHistoryTag(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_DateRangeOrderHistoryTag_0(): this {
        $this->jinit_StoreValidationTransformTag_0();
        $this->initFields_DateRangeOrderHistoryTag();
        return $this;
    }
    public function setStatus_1(dynamic $value): void {
        $this->status = $value;
    }
    public function doStartTag_0(): int {
        try {
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->JSPTAG)) {
                $this->logUtil->putF_3('Tag Start', $this, $this->tagStrings->DO_START_TAG);
            }
            $this->setName_1('Range Order History View');
            $this->setObjectFile_1('views.admin.orderhistory.DateRangeOrderHistoryView');
            if (($this->getCommand_0() !== null)) {
                if ((\JV::compareTo_1($this->getCommand_0(), \org\allbinary\globals\GLOBALS2::$VIEW) == 0)) {
                } else {
                    throw \JR::t((new \java\lang\Exception())->jinit_Exception_1(('No Such View Command: ' . \JR::str($this->getCommand_0()))));
                }
                return parent::doStartTag_0();
            }
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('Command Null'));
        } catch (\Throwable $jxN69295) {
            $jcN69295 = \JR::caught($jxN69295);
            if (($jcN69295 is \java\lang\Exception)) {
                $e = $jcN69295;
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendJspTagRedirect_2($this->pageContext, $e);
            return static::$SKIP_BODY;
            } else {
                throw $jxN69295;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_DateRangeOrderHistoryTag(): void {
    \tags\admin\DateRangeOrderHistoryTag::jclinit();
}

