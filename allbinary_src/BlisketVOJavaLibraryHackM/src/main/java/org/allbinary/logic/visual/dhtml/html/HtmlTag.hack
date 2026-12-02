// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\dhtml\html;

class HtmlTag extends \java\lang\Object_ {
    public dynamic $otherAttributes = null;
    public static bool $jci_HtmlTag = false;

    public static function jclinit(): void {
        if (self::$jci_HtmlTag) {
            return;
        }
        self::$jci_HtmlTag = true;
    }

    public function initFields_HtmlTag(): this {
        return $this;
    }
    public function jinit_HtmlTag_0(): this {
        $this->jinit_Object_0();
        $this->initFields_HtmlTag();
        $this->otherAttributes = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
        return $this;
    }
    public function addAttribute_2(dynamic $key, dynamic $value): void {
        $this->otherAttributes->put_2($key, $value);
    }
}

<<__DynamicallyCallable>>
function jclinit_HtmlTag(): void {
    \org\allbinary\logic\visual\dhtml\html\HtmlTag::jclinit();
}

