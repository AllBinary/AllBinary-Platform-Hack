// Generated Code Do Not Modify
namespace admin\taghelpers;

class XmlOptionItemsRequestHelperFactory extends \admin\taghelpers\TagHelperFactory {
    public dynamic $logUtil = null;
    public static bool $jci_XmlOptionItemsRequestHelperFactory = false;

    public static function jclinit(): void {
        if (self::$jci_XmlOptionItemsRequestHelperFactory) {
            return;
        }
        self::$jci_XmlOptionItemsRequestHelperFactory = true;
    }

    public function initFields_XmlOptionItemsRequestHelperFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_XmlOptionItemsRequestHelperFactory_0(): this {
        $this->jinit_TagHelperFactory_0();
        $this->initFields_XmlOptionItemsRequestHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        try {
            return (new \admin\taghelpers\XmlOptionItemsRequestHelper())->jinit_XmlOptionItemsRequestHelper_2($hashMap, $pageContext);
        } catch (\Throwable $jxN68735) {
            $jcN68735 = \JR::caught($jxN68735);
            if (($jcN68735 is \java\lang\Exception)) {
                $e = $jcN68735;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->GET_INSTANCE, $e);
            }
            return null;
            } else {
                throw $jxN68735;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_XmlOptionItemsRequestHelperFactory(): void {
    \admin\taghelpers\XmlOptionItemsRequestHelperFactory::jclinit();
}

