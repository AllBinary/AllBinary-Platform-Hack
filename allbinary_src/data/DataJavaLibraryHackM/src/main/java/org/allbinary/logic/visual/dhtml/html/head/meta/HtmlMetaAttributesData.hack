// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\dhtml\html\head\meta;

class HtmlMetaAttributesData extends \java\lang\Object_ {
    public dynamic $NAME_VALUE = null;
    public dynamic $HTTP_EQUIV_VALUE = null;
    public static bool $jci_HtmlMetaAttributesData = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_HtmlMetaAttributesData) {
            return;
        }
        self::$jci_HtmlMetaAttributesData = true;
        self::$instance = (new \org\allbinary\logic\visual\dhtml\html\head\meta\HtmlMetaAttributesData())->jinit_HtmlMetaAttributesData_0();
    }

    public function initFields_HtmlMetaAttributesData(): this {
        $this->NAME_VALUE = 'name';
        $this->HTTP_EQUIV_VALUE = 'http-equiv';
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_HtmlMetaAttributesData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_HtmlMetaAttributesData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_HtmlMetaAttributesData(): void {
    \org\allbinary\logic\visual\dhtml\html\head\meta\HtmlMetaAttributesData::jclinit();
}

