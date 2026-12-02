// Generated Code Do Not Modify
namespace admin\taghelpers;

class AdminConfigurationRequestHelperFactory extends \admin\taghelpers\TagHelperFactory {
    public dynamic $logUtil = null;
    public static bool $jci_AdminConfigurationRequestHelperFactory = false;

    public static function jclinit(): void {
        if (self::$jci_AdminConfigurationRequestHelperFactory) {
            return;
        }
        self::$jci_AdminConfigurationRequestHelperFactory = true;
    }

    public function initFields_AdminConfigurationRequestHelperFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_AdminConfigurationRequestHelperFactory_0(): this {
        $this->jinit_TagHelperFactory_0();
        $this->initFields_AdminConfigurationRequestHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        try {
            return (new \admin\taghelpers\AdminConfigurationRequestHelper())->jinit_AdminConfigurationRequestHelper_2($hashMap, $pageContext);
        } catch (\Throwable $jxN68529) {
            $jcN68529 = \JR::caught($jxN68529);
            if (($jcN68529 is \java\lang\Exception)) {
                $e = $jcN68529;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->GET_INSTANCE, $e);
            }
            return null;
            } else {
                throw $jxN68529;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_AdminConfigurationRequestHelperFactory(): void {
    \admin\taghelpers\AdminConfigurationRequestHelperFactory::jclinit();
}

