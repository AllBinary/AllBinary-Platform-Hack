// Generated Code Do Not Modify
namespace admin\taghelpers;

class SpecialItemsHelperFactory extends \admin\taghelpers\TagHelperFactory {
    public dynamic $logUtil = null;
    public static bool $jci_SpecialItemsHelperFactory = false;

    public static function jclinit(): void {
        if (self::$jci_SpecialItemsHelperFactory) {
            return;
        }
        self::$jci_SpecialItemsHelperFactory = true;
    }

    public function initFields_SpecialItemsHelperFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_SpecialItemsHelperFactory_0(): this {
        $this->jinit_TagHelperFactory_0();
        $this->initFields_SpecialItemsHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        try {
            return (new \admin\taghelpers\SpecialItemsHelper())->jinit_SpecialItemsHelper_2($hashMap, $pageContext);
        } catch (\Throwable $jxN68551) {
            $jcN68551 = \JR::caught($jxN68551);
            if (($jcN68551 is \java\lang\Exception)) {
                $e = $jcN68551;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->GET_INSTANCE, $e);
            }
            return null;
            } else {
                throw $jxN68551;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_SpecialItemsHelperFactory(): void {
    \admin\taghelpers\SpecialItemsHelperFactory::jclinit();
}

