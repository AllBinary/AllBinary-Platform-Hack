// Generated Code Do Not Modify
namespace admin\taghelpers;

class OrderHelperFactory extends \admin\taghelpers\TagHelperFactory {
    public dynamic $logUtil = null;
    public static bool $jci_OrderHelperFactory = false;

    public static function jclinit(): void {
        if (self::$jci_OrderHelperFactory) {
            return;
        }
        self::$jci_OrderHelperFactory = true;
    }

    public function initFields_OrderHelperFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_OrderHelperFactory_0(): this {
        $this->jinit_TagHelperFactory_0();
        $this->initFields_OrderHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        try {
            return (new \admin\taghelpers\OrderHelper())->jinit_OrderHelper_2($hashMap, $pageContext);
        } catch (\Throwable $jxN69250) {
            $jcN69250 = \JR::caught($jxN69250);
            if (($jcN69250 is \java\lang\Exception)) {
                $e = $jcN69250;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->GET_INSTANCE, $e);
            }
            return null;
            } else {
                throw $jxN69250;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_OrderHelperFactory(): void {
    \admin\taghelpers\OrderHelperFactory::jclinit();
}

