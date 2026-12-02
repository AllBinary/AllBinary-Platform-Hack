// Generated Code Do Not Modify
namespace admin\taghelpers;

class DownloadItemsRequestHelperFactory extends \admin\taghelpers\TagHelperFactory {
    public dynamic $logUtil = null;
    public static bool $jci_DownloadItemsRequestHelperFactory = false;

    public static function jclinit(): void {
        if (self::$jci_DownloadItemsRequestHelperFactory) {
            return;
        }
        self::$jci_DownloadItemsRequestHelperFactory = true;
    }

    public function initFields_DownloadItemsRequestHelperFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_DownloadItemsRequestHelperFactory_0(): this {
        $this->jinit_TagHelperFactory_0();
        $this->initFields_DownloadItemsRequestHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        try {
            return (new \admin\taghelpers\DownloadItemsRequestHelper())->jinit_DownloadItemsRequestHelper_2($hashMap, $pageContext);
        } catch (\Throwable $jxN68686) {
            $jcN68686 = \JR::caught($jxN68686);
            if (($jcN68686 is \java\lang\Exception)) {
                $e = $jcN68686;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->GET_INSTANCE, $e);
            }
            return null;
            } else {
                throw $jxN68686;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_DownloadItemsRequestHelperFactory(): void {
    \admin\taghelpers\DownloadItemsRequestHelperFactory::jclinit();
}

