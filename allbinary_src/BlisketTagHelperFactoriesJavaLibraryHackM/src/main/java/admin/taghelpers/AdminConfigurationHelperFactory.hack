// Generated Code Do Not Modify
namespace admin\taghelpers;

class AdminConfigurationHelperFactory extends \admin\taghelpers\TagHelperFactory {
    public dynamic $logUtil = null;
    public static bool $jci_AdminConfigurationHelperFactory = false;

    public static function jclinit(): void {
        if (self::$jci_AdminConfigurationHelperFactory) {
            return;
        }
        self::$jci_AdminConfigurationHelperFactory = true;
    }

    public function initFields_AdminConfigurationHelperFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_AdminConfigurationHelperFactory_0(): this {
        $this->jinit_TagHelperFactory_0();
        $this->initFields_AdminConfigurationHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        try {
            return (new \admin\taghelpers\AdminConfigurationHelper())->jinit_AdminConfigurationHelper_2($hashMap, $pageContext);
        } catch (\Throwable $jxN68513) {
            $jcN68513 = \JR::caught($jxN68513);
            if (($jcN68513 is \java\lang\Exception)) {
                $e = $jcN68513;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->GET_INSTANCE, $e);
            }
            return null;
            } else {
                throw $jxN68513;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_AdminConfigurationHelperFactory(): void {
    \admin\taghelpers\AdminConfigurationHelperFactory::jclinit();
}

