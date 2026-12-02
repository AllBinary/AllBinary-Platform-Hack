// Generated Code Do Not Modify
namespace taghelpers\transform\info;

class TransformInfoHelperFactory extends \admin\taghelpers\TagHelperFactory {
    public dynamic $logUtil = null;
    public static bool $jci_TransformInfoHelperFactory = false;

    public static function jclinit(): void {
        if (self::$jci_TransformInfoHelperFactory) {
            return;
        }
        self::$jci_TransformInfoHelperFactory = true;
    }

    public function initFields_TransformInfoHelperFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_TransformInfoHelperFactory_0(): this {
        $this->jinit_TagHelperFactory_0();
        $this->initFields_TransformInfoHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        try {
            return (new \taghelpers\transform\info\TransformInfoHelper())->jinit_TransformInfoHelper_2($hashMap, $pageContext);
        } catch (\Throwable $jxN68576) {
            $jcN68576 = \JR::caught($jxN68576);
            if (($jcN68576 is \java\lang\Exception)) {
                $e = $jcN68576;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->GET_INSTANCE, $e);
            }
            return null;
            } else {
                throw $jxN68576;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_TransformInfoHelperFactory(): void {
    \taghelpers\transform\info\TransformInfoHelperFactory::jclinit();
}

