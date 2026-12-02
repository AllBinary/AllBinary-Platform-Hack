// Generated Code Do Not Modify
namespace admin\taghelpers;

class WorkFlowRequestHelperFactory extends \admin\taghelpers\TagHelperFactory {
    public dynamic $logUtil = null;
    public static bool $jci_WorkFlowRequestHelperFactory = false;

    public static function jclinit(): void {
        if (self::$jci_WorkFlowRequestHelperFactory) {
            return;
        }
        self::$jci_WorkFlowRequestHelperFactory = true;
    }

    public function initFields_WorkFlowRequestHelperFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_WorkFlowRequestHelperFactory_0(): this {
        $this->jinit_TagHelperFactory_0();
        $this->initFields_WorkFlowRequestHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        try {
            return (new \admin\taghelpers\WorkFlowHelper())->jinit_WorkFlowHelper_2($hashMap, $pageContext);
        } catch (\Throwable $jxN68561) {
            $jcN68561 = \JR::caught($jxN68561);
            if (($jcN68561 is \java\lang\Exception)) {
                $e = $jcN68561;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->GET_INSTANCE, $e);
            }
            return null;
            } else {
                throw $jxN68561;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_WorkFlowRequestHelperFactory(): void {
    \admin\taghelpers\WorkFlowRequestHelperFactory::jclinit();
}

