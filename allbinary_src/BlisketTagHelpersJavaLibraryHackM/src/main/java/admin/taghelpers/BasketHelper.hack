// Generated Code Do Not Modify
namespace admin\taghelpers;

class BasketHelper extends \admin\taghelpers\TagHelper {
    public dynamic $logUtil = null;
    public dynamic $weblisketSession = null;
    public dynamic $storeFrontInterface = null;
    public dynamic $propertiesHashMap = null;
    public dynamic $pageContext = null;
    public int $MAX = 0;
    public static bool $jci_BasketHelper = false;

    public static function jclinit(): void {
        if (self::$jci_BasketHelper) {
            return;
        }
        self::$jci_BasketHelper = true;
    }

    public function initFields_BasketHelper(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->MAX = 200;
        return $this;
    }
    public function jinit_BasketHelper_2(dynamic $hashMap, dynamic $pageContext): this {
        $this->jinit_TagHelper_0();
        $this->initFields_BasketHelper();
        $this->propertiesHashMap = $hashMap;
        $this->pageContext = $pageContext;
        $storeName = $this->propertiesHashMap->get_1(\org\allbinary\business\context\modules\storefront\StoreFrontData::getInstance_0()->NAME);
        if (($storeName !== null)) {
            $this->storeFrontInterface = \org\allbinary\business\context\modules\storefront\StoreFrontFactory::getInstance_1($storeName);
        }
        $this->weblisketSession = (new \org\allbinary\logic\communication\http\request\session\WeblisketSession())->jinit_WeblisketSession_2($hashMap, $pageContext);
        return $this;
    }
    public function isBasketEmpty_0(): dynamic {
        try {
            $basket = $this->weblisketSession->getOrder_0()->getBasket_0();
            if ((\JV::intValue_0($basket->getNumberOfItems_0()) <= 0)) {
                return true;
            } else {
                return false;
            }
        } catch (\Throwable $jxN71094) {
            $jcN71094 = \JR::caught($jxN71094);
            if (($jcN71094 is \java\lang\Exception)) {
                $e = $jcN71094;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'isBasketEmpty()', $e);
            }
            return true;
            } else {
                throw $jxN71094;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_BasketHelper(): void {
    \admin\taghelpers\BasketHelper::jclinit();
}

