// Generated Code Do Not Modify
namespace org\allbinary\globals;

class UrlGlobalsView extends \java\lang\Object_ implements \org\allbinary\data\tree\dom\DomNodeInterface {
    public static bool $jci_UrlGlobalsView = false;

    public static function jclinit(): void {
        if (self::$jci_UrlGlobalsView) {
            return;
        }
        self::$jci_UrlGlobalsView = true;
    }

    public function initFields_UrlGlobalsView(): this {
        return $this;
    }
    public function jinit_UrlGlobalsView_0(): this {
        $this->jinit_Object_0();
        $this->initFields_UrlGlobalsView();
        return $this;
    }
    public function toXmlNode_1(dynamic $document): dynamic {
        $hashMap = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
        $hashMap->put_2(\org\allbinary\globals\UrlGlobalsData::$WEBAPPPATH, \org\allbinary\globals\URLGLOBALS::getWebappPath_0());
        $node = \org\allbinary\data\tree\dom\ModDomHelper::createNameValueNodes_3($document, \org\allbinary\globals\UrlGlobalsData::$NAME, $hashMap);
        return $node;
    }
}

<<__DynamicallyCallable>>
function jclinit_UrlGlobalsView(): void {
    \org\allbinary\globals\UrlGlobalsView::jclinit();
}

