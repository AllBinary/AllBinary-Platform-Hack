// Generated Code Do Not Modify
namespace taghelpers\transform\info;

class TransformInfoRequestHelperFactory extends \admin\taghelpers\TagHelperFactory {
    public dynamic $logUtil = null;
    public static bool $jci_TransformInfoRequestHelperFactory = false;

    public static function jclinit(): void {
        if (self::$jci_TransformInfoRequestHelperFactory) {
            return;
        }
        self::$jci_TransformInfoRequestHelperFactory = true;
    }

    public function initFields_TransformInfoRequestHelperFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_TransformInfoRequestHelperFactory_0(): this {
        $this->jinit_TagHelperFactory_0();
        $this->initFields_TransformInfoRequestHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        try {
            return (new \taghelpers\transform\info\TransformInfoRequestHelper())->jinit_TransformInfoRequestHelper_2($hashMap, $pageContext);
        } catch (\Throwable $jxN68758) {
            $jcN68758 = \JR::caught($jxN68758);
            if (($jcN68758 is \java\lang\Exception)) {
                $e = $jcN68758;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->GET_INSTANCE, $e);
            }
            return null;
            } else {
                throw $jxN68758;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_TransformInfoRequestHelperFactory(): void {
    \taghelpers\transform\info\TransformInfoRequestHelperFactory::jclinit();
}

