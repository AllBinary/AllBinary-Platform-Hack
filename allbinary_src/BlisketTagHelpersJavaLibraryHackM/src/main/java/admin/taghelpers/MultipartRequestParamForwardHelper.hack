// Generated Code Do Not Modify
namespace admin\taghelpers;

class MultipartRequestParamForwardHelper extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $pageContext = null;
    public dynamic $requestMapInterface = null;
    public dynamic $page = null;
    public dynamic $command = null;
    public dynamic $paramVector = null;
    public static bool $jci_MultipartRequestParamForwardHelper = false;

    public static function jclinit(): void {
        if (self::$jci_MultipartRequestParamForwardHelper) {
            return;
        }
        self::$jci_MultipartRequestParamForwardHelper = true;
    }

    public function initFields_MultipartRequestParamForwardHelper(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_MultipartRequestParamForwardHelper_5(dynamic $parentHelperTag, dynamic $page, dynamic $command, dynamic $paramVector, dynamic $pageContext): this {
        $this->jinit_Object_0();
        $this->initFields_MultipartRequestParamForwardHelper();
        $this->pageContext = $pageContext;
        $this->page = $page;
        $this->command = $command;
        $this->paramVector = $paramVector;
        $this->requestMapInterface = \admin\taghelpers\InventoryItemViewParentTagHelper::getInstance_0()->getRequestMapInterface_1($parentHelperTag);
        return $this;
    }
    public function forward_0(): void {
        try {
            if ($this->shouldForward_0()) {
                $params = $this->getParams_0();
                $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
                $stringBuffer->append_1($this->page);
                $stringBuffer->append_1($params);
                $this->pageContext->forward_1($stringBuffer->toString_0());
            }
        } catch (\Throwable $jxN70360) {
            $jcN70360 = \JR::caught($jxN70360);
            if (($jcN70360 is \java\lang\Exception)) {
                $e = $jcN70360;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($commonStrings->EXCEPTION, $this, 'forward()', $e);
            }
            } else {
                throw $jxN70360;
            }
        }
    }
    public function getParams_0(): dynamic {
        $commonSeps = \org\allbinary\string\CommonSeps::getInstance_0();
        $AMP = $commonSeps->AMPERSAND;
        $QUESTION = $commonSeps->QUESTION;
        $EQUALS = $commonSeps->EQUALS;
        $hashMap = $this->requestMapInterface->getRequestHashMap_0();
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $size = $this->paramVector->size_0();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $key = $this->paramVector->get_1($index);
            $value = $hashMap->get_1($key);
            if (($index != 0)) {
                $stringBuffer->append_1($AMP);
            } else {
                $stringBuffer->append_1($QUESTION);
            }
            $stringBuffer->append_1($key);
            $stringBuffer->append_1($EQUALS);
            $stringBuffer->append_1($value);
        }
        return $stringBuffer->toString_0();
    }
    public function shouldForward_0(): bool {
        $hashMap = $this->requestMapInterface->getRequestHashMap_0();
        $requestCommand = $hashMap->get_1(\org\allbinary\globals\GLOBALS2::$ADMINCOMMAND);
        if ((\org\allbinary\logic\string\StringValidationUtil::getInstance_0()->isEmpty_1($this->command) || (((!\org\allbinary\logic\string\StringValidationUtil::getInstance_0()->isEmpty_1($requestCommand)) && (\JS::compareTo_1($this->command, $requestCommand) == 0))))) {
            return true;
        }
        return false;
    }
}

<<__DynamicallyCallable>>
function jclinit_MultipartRequestParamForwardHelper(): void {
    \admin\taghelpers\MultipartRequestParamForwardHelper::jclinit();
}

