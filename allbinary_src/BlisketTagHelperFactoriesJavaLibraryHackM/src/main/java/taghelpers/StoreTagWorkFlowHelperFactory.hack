// Generated Code Do Not Modify
namespace taghelpers;

class StoreTagWorkFlowHelperFactory extends \admin\taghelpers\TagHelperFactory {
    public dynamic $logUtil = null;
    public static bool $jci_StoreTagWorkFlowHelperFactory = false;

    public static function jclinit(): void {
        if (self::$jci_StoreTagWorkFlowHelperFactory) {
            return;
        }
        self::$jci_StoreTagWorkFlowHelperFactory = true;
    }

    public function initFields_StoreTagWorkFlowHelperFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_StoreTagWorkFlowHelperFactory_0(): this {
        $this->jinit_TagHelperFactory_0();
        $this->initFields_StoreTagWorkFlowHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        try {
            return (new \taghelpers\StoreTagWorkFlowHelper())->jinit_StoreTagWorkFlowHelper_2($hashMap, $pageContext);
        } catch (\Throwable $jxN68635) {
            $jcN68635 = \JR::caught($jxN68635);
            if (($jcN68635 is \java\lang\Exception)) {
                $e = $jcN68635;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->GET_INSTANCE, $e);
            }
            return null;
            } else {
                throw $jxN68635;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_StoreTagWorkFlowHelperFactory(): void {
    \taghelpers\StoreTagWorkFlowHelperFactory::jclinit();
}

