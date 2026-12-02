// Generated Code Do Not Modify
namespace admin\taghelpers;

class PermissionItemsRequestHelperFactory extends \admin\taghelpers\TagHelperFactory {
    public dynamic $logUtil = null;
    public static bool $jci_PermissionItemsRequestHelperFactory = false;

    public static function jclinit(): void {
        if (self::$jci_PermissionItemsRequestHelperFactory) {
            return;
        }
        self::$jci_PermissionItemsRequestHelperFactory = true;
    }

    public function initFields_PermissionItemsRequestHelperFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_PermissionItemsRequestHelperFactory_0(): this {
        $this->jinit_TagHelperFactory_0();
        $this->initFields_PermissionItemsRequestHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        try {
            return (new \admin\taghelpers\PermissionItemsRequestHelper())->jinit_PermissionItemsRequestHelper_2($hashMap, $pageContext);
        } catch (\Throwable $jxN68770) {
            $jcN68770 = \JR::caught($jxN68770);
            if (($jcN68770 is \java\lang\Exception)) {
                $e = $jcN68770;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->GET_INSTANCE, $e);
            }
            return null;
            } else {
                throw $jxN68770;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_PermissionItemsRequestHelperFactory(): void {
    \admin\taghelpers\PermissionItemsRequestHelperFactory::jclinit();
}

