// Generated Code Do Not Modify
namespace admin\taghelpers;

class UpdateOrderHelperFactory extends \admin\taghelpers\TagHelperFactory {
    public dynamic $logUtil = null;
    public static bool $jci_UpdateOrderHelperFactory = false;

    public static function jclinit(): void {
        if (self::$jci_UpdateOrderHelperFactory) {
            return;
        }
        self::$jci_UpdateOrderHelperFactory = true;
    }

    public function initFields_UpdateOrderHelperFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_UpdateOrderHelperFactory_0(): this {
        $this->jinit_TagHelperFactory_0();
        $this->initFields_UpdateOrderHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        try {
            return (new \admin\taghelpers\UpdateOrderHelper())->jinit_UpdateOrderHelper_2($hashMap, $pageContext);
        } catch (\Throwable $jxN68643) {
            $jcN68643 = \JR::caught($jxN68643);
            if (($jcN68643 is \java\lang\Exception)) {
                $e = $jcN68643;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->GET_INSTANCE, $e);
            }
            return null;
            } else {
                throw $jxN68643;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_UpdateOrderHelperFactory(): void {
    \admin\taghelpers\UpdateOrderHelperFactory::jclinit();
}

