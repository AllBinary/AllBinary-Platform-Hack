// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\dhtml\html\head\meta;

class HtmlMetaAttributeValuesData extends \java\lang\Object_ {
    public dynamic $ABSTRACT = null;
    public dynamic $DESCRIPTION = null;
    public dynamic $KEYWORDS = null;
    public static bool $jci_HtmlMetaAttributeValuesData = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_HtmlMetaAttributeValuesData) {
            return;
        }
        self::$jci_HtmlMetaAttributeValuesData = true;
        self::$instance = (new \org\allbinary\logic\visual\dhtml\html\head\meta\HtmlMetaAttributeValuesData())->jinit_HtmlMetaAttributeValuesData_0();
    }

    public function initFields_HtmlMetaAttributeValuesData(): this {
        $this->ABSTRACT = 'abstract';
        $this->DESCRIPTION = 'description';
        $this->KEYWORDS = 'keywords';
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_HtmlMetaAttributeValuesData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_HtmlMetaAttributeValuesData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_HtmlMetaAttributeValuesData(): void {
    \org\allbinary\logic\visual\dhtml\html\head\meta\HtmlMetaAttributeValuesData::jclinit();
}

