// Generated Code Do Not Modify
namespace admin\taghelpers;

class StoreFrontHelper extends \admin\taghelpers\TagHelper {
    public dynamic $storeFrontInterface = null;
    public dynamic $currentLocation = null;
    public dynamic $currentHomeLocation = null;
    public static bool $jci_StoreFrontHelper = false;

    public static function jclinit(): void {
        if (self::$jci_StoreFrontHelper) {
            return;
        }
        self::$jci_StoreFrontHelper = true;
    }

    public function initFields_StoreFrontHelper(): this {
        return $this;
    }
    public function jinit_StoreFrontHelper_2(dynamic $hashMap, dynamic $pageContext): this {
        $this->jinit_TagHelper_0();
        $this->initFields_StoreFrontHelper();
        $storeName = $hashMap->get_1(\org\allbinary\business\context\modules\storefront\StoreFrontData::getInstance_0()->NAME);
        if (($storeName !== null)) {
            $this->storeFrontInterface = \org\allbinary\business\context\modules\storefront\StoreFrontFactory::getInstance_1($storeName);
            $this->currentLocation = (new \org\allbinary\logic\string\regex\replace\Replace())->jinit_Replace_2(\org\allbinary\string\CommonSeps::getInstance_0()->SPACE, '%20')->all_1((\JR::s($this->storeFrontInterface->getCurrentHostName_0()) . \JR::s($this->storeFrontInterface->getCurrentHostNamePath_0())));
            $this->currentHomeLocation = (new \org\allbinary\logic\string\regex\replace\Replace())->jinit_Replace_2(\org\allbinary\string\CommonSeps::getInstance_0()->SPACE, '%20')->all_1((\JR::s($this->storeFrontInterface->getCurrentHomeHostName_0()) . \JR::s($this->storeFrontInterface->getCurrentHomeHostNamePath_0())));
        } else {
            $stringUtil = \org\allbinary\logic\string\StringUtil::getInstance_0();
            $this->storeFrontInterface = (new \org\allbinary\business\context\modules\storefront\StoreFront())->jinit_StoreFront_0();
            $this->currentLocation = $stringUtil->EMPTY_STRING;
            $this->currentHomeLocation = $stringUtil->EMPTY_STRING;
        }
        return $this;
    }
    public function getCurrentLocation_0(): dynamic {
        return $this->currentLocation;
    }
    public function getCurrentHomeLocation_0(): dynamic {
        return $this->currentHomeLocation;
    }
}

<<__DynamicallyCallable>>
function jclinit_StoreFrontHelper(): void {
    \admin\taghelpers\StoreFrontHelper::jclinit();
}

