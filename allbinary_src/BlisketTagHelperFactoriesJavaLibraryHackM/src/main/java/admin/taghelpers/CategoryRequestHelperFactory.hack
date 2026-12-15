// Generated Code Do Not Modify
namespace admin\taghelpers;

class CategoryRequestHelperFactory extends \admin\taghelpers\TagHelperFactory {
    public dynamic $logUtil = null;
    public static bool $jci_CategoryRequestHelperFactory = false;

    public static function jclinit(): void {
        if (self::$jci_CategoryRequestHelperFactory) {
            return;
        }
        self::$jci_CategoryRequestHelperFactory = true;
    }

    public function initFields_CategoryRequestHelperFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_CategoryRequestHelperFactory_0(): this {
        $this->jinit_TagHelperFactory_0();
        $this->initFields_CategoryRequestHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        try {
            return (new \admin\taghelpers\CategoryRequestHelper())->jinit_CategoryRequestHelper_2($hashMap, $pageContext);
        } catch (\Throwable $jxN68968) {
            $jcN68968 = \JR::caught($jxN68968);
            if (($jcN68968 is \java\lang\Exception)) {
                $e = $jcN68968;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->GET_INSTANCE, $e);
            }
            return null;
            } else {
                throw $jxN68968;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_CategoryRequestHelperFactory(): void {
    \admin\taghelpers\CategoryRequestHelperFactory::jclinit();
}

