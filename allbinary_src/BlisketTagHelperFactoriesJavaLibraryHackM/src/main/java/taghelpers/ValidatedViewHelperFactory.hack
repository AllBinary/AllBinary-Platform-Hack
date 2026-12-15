// Generated Code Do Not Modify
namespace taghelpers;

class ValidatedViewHelperFactory extends \admin\taghelpers\TagHelperFactory {
    public dynamic $logUtil = null;
    public static bool $jci_ValidatedViewHelperFactory = false;

    public static function jclinit(): void {
        if (self::$jci_ValidatedViewHelperFactory) {
            return;
        }
        self::$jci_ValidatedViewHelperFactory = true;
    }

    public function initFields_ValidatedViewHelperFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_ValidatedViewHelperFactory_0(): this {
        $this->jinit_TagHelperFactory_0();
        $this->initFields_ValidatedViewHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        try {
            return (new \taghelpers\ValidationViewHelper())->jinit_ValidationViewHelper_2($hashMap, $pageContext);
        } catch (\Throwable $jxN69224) {
            $jcN69224 = \JR::caught($jxN69224);
            if (($jcN69224 is \java\lang\Exception)) {
                $e = $jcN69224;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->GET_INSTANCE, $e);
            }
            return null;
            } else {
                throw $jxN69224;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_ValidatedViewHelperFactory(): void {
    \taghelpers\ValidatedViewHelperFactory::jclinit();
}

