// Generated Code Do Not Modify
namespace taghelpers;

class ViewHelperFactory extends \admin\taghelpers\TagHelperFactory {
    public dynamic $logUtil = null;
    public static bool $jci_ViewHelperFactory = false;

    public static function jclinit(): void {
        if (self::$jci_ViewHelperFactory) {
            return;
        }
        self::$jci_ViewHelperFactory = true;
    }

    public function initFields_ViewHelperFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_ViewHelperFactory_0(): this {
        $this->jinit_TagHelperFactory_0();
        $this->initFields_ViewHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        try {
            return (new \taghelpers\ViewHelper())->jinit_ViewHelper_2($hashMap, $pageContext);
        } catch (\Throwable $jxN68956) {
            $jcN68956 = \JR::caught($jxN68956);
            if (($jcN68956 is \java\lang\Exception)) {
                $e = $jcN68956;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->GET_INSTANCE, $e);
            }
            return null;
            } else {
                throw $jxN68956;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_ViewHelperFactory(): void {
    \taghelpers\ViewHelperFactory::jclinit();
}

