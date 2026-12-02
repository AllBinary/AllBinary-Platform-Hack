// Generated Code Do Not Modify
namespace admin\taghelpers;

class CategoryHelperFactory extends \admin\taghelpers\TagHelperFactory {
    public dynamic $logUtil = null;
    public static bool $jci_CategoryHelperFactory = false;

    public static function jclinit(): void {
        if (self::$jci_CategoryHelperFactory) {
            return;
        }
        self::$jci_CategoryHelperFactory = true;
    }

    public function initFields_CategoryHelperFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_CategoryHelperFactory_0(): this {
        $this->jinit_TagHelperFactory_0();
        $this->initFields_CategoryHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        try {
            return (new \admin\taghelpers\CategoryHelper())->jinit_CategoryHelper_2($hashMap, $pageContext);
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
function jclinit_CategoryHelperFactory(): void {
    \admin\taghelpers\CategoryHelperFactory::jclinit();
}

