// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\dhtml\style\css\property;

class CssPropertyView extends \java\lang\Object_ implements \org\allbinary\data\tree\dom\DomNodeInterface {
    public dynamic $commonStrings = null;
    public dynamic $cssProperty = null;
    public static bool $jci_CssPropertyView = false;

    public static function jclinit(): void {
        if (self::$jci_CssPropertyView) {
            return;
        }
        self::$jci_CssPropertyView = true;
    }

    public function initFields_CssPropertyView(): this {
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        return $this;
    }
    public function jinit_CssPropertyView_1_String(dynamic $name): this {
        $this->jinit_Object_0();
        $this->initFields_CssPropertyView();
        $this->cssProperty = (new \org\allbinary\logic\visual\dhtml\style\css\property\CssProperty())->jinit_CssProperty_1($name);
        return $this;
    }
    public function jinit_CssPropertyView_1_Node(dynamic $node): this {
        $this->jinit_Object_0();
        $this->initFields_CssPropertyView();
        $this->cssProperty = (new \org\allbinary\logic\visual\dhtml\style\css\property\CssProperty())->jinit_CssProperty_1($node);
        return $this;
    }
    public function jinit_CssPropertyView_1_CssProperty(dynamic $cssProperty): this {
        $this->jinit_Object_0();
        $this->initFields_CssPropertyView();
        $this->cssProperty = $cssProperty;
        return $this;
    }
    public function getProperty_0(): dynamic {
        return $this->cssProperty;
    }
    public function toXmlNode_1(dynamic $document): dynamic {
        return $this->cssProperty->toXmlNode_1($document);
    }
    public function jinit_CssPropertyView_1(dynamic $a1): this {
        if ((\JR::isStr($a1) || $a1 === null)) {
            return $this->jinit_CssPropertyView_1_String($a1);
        }
        if ((\JR::isA($a1, 'Node') || $a1 === null)) {
            return $this->jinit_CssPropertyView_1_Node($a1);
        }
        if ((\JR::isA($a1, 'CssProperty') || $a1 === null)) {
            return $this->jinit_CssPropertyView_1_CssProperty($a1);
        }
        return $this->jinit_CssPropertyView_1_String($a1);
    }
}

<<__DynamicallyCallable>>
function jclinit_CssPropertyView(): void {
    \org\allbinary\logic\visual\dhtml\style\css\property\CssPropertyView::jclinit();
}

