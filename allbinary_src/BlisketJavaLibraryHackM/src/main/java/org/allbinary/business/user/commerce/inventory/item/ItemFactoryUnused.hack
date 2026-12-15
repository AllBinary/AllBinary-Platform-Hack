// Generated Code Do Not Modify
namespace org\allbinary\business\user\commerce\inventory\item;

class ItemFactoryUnused extends \java\lang\Object_ {
    public static bool $jci_ItemFactoryUnused = false;

    public static function jclinit(): void {
        if (self::$jci_ItemFactoryUnused) {
            return;
        }
        self::$jci_ItemFactoryUnused = true;
    }

    public function initFields_ItemFactoryUnused(): this {
        return $this;
    }
    public function jinit_ItemFactoryUnused_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ItemFactoryUnused();
        return $this;
    }
    public static function getInstance_1_HashMap(dynamic $hashMap): dynamic {
        return (new \org\allbinary\business\user\commerce\inventory\item\Item())->jinit_Item_1($hashMap);
    }
    public static function getInstance_1_HttpServletRequest(dynamic $request): dynamic {
        return (new \org\allbinary\business\user\commerce\inventory\item\Item())->jinit_Item_1((new \org\allbinary\logic\communication\http\request\RequestParams())->jinit_RequestParams_1($request)->toHashMap_0());
    }
    public static function getInstance_1(dynamic $a1): dynamic {
        if ((\JR::isA($a1, 'HashMap') || $a1 === null)) {
            return self::getInstance_1_HashMap($a1);
        }
        if ((\JR::isA($a1, 'HttpServletRequest') || $a1 === null)) {
            return self::getInstance_1_HttpServletRequest($a1);
        }
        return self::getInstance_1_HashMap($a1);
    }
}

<<__DynamicallyCallable>>
function jclinit_ItemFactoryUnused(): void {
    \org\allbinary\business\user\commerce\inventory\item\ItemFactoryUnused::jclinit();
}

