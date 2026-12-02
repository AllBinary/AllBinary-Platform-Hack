// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\theme;

class ThemePropertiesView extends \java\lang\Object_ implements \org\allbinary\data\tree\dom\DomNodeInterface {
    public dynamic $themeInterface = null;
    public static bool $jci_ThemePropertiesView = false;

    public static function jclinit(): void {
        if (self::$jci_ThemePropertiesView) {
            return;
        }
        self::$jci_ThemePropertiesView = true;
    }

    public function initFields_ThemePropertiesView(): this {
        return $this;
    }
    public function jinit_ThemePropertiesView_1(dynamic $themeInterface): this {
        $this->jinit_Object_0();
        $this->initFields_ThemePropertiesView();
        $this->themeInterface = $themeInterface;
        return $this;
    }
    public function toXmlNode_1(dynamic $document): dynamic {
        $node = \org\allbinary\data\tree\dom\ModDomHelper::createNameValueNodes_3($document, \org\allbinary\logic\visual\theme\ThemeData::getInstance_0()->NAME, $this->themeInterface->toHashMap_0());
        return $node;
    }
}

<<__DynamicallyCallable>>
function jclinit_ThemePropertiesView(): void {
    \org\allbinary\logic\visual\theme\ThemePropertiesView::jclinit();
}

