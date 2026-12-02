// Generated Code Do Not Modify
namespace admin\taghelpers;

class StaticPagesRequestHelperFactory extends \admin\taghelpers\TagHelperFactory {
    public dynamic $logUtil = null;
    public static bool $jci_StaticPagesRequestHelperFactory = false;

    public static function jclinit(): void {
        if (self::$jci_StaticPagesRequestHelperFactory) {
            return;
        }
        self::$jci_StaticPagesRequestHelperFactory = true;
    }

    public function initFields_StaticPagesRequestHelperFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_StaticPagesRequestHelperFactory_0(): this {
        $this->jinit_TagHelperFactory_0();
        $this->initFields_StaticPagesRequestHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        try {
            return (new \admin\taghelpers\StaticPagesRequestHelper())->jinit_StaticPagesRequestHelper_2($hashMap, $pageContext);
        } catch (\Throwable $jxN68839) {
            $jcN68839 = \JR::caught($jxN68839);
            if (($jcN68839 is \java\lang\Exception)) {
                $e = $jcN68839;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->GET_INSTANCE, $e);
            }
            return null;
            } else {
                throw $jxN68839;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_StaticPagesRequestHelperFactory(): void {
    \admin\taghelpers\StaticPagesRequestHelperFactory::jclinit();
}

