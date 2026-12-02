// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\dhtml\html\head\meta;

class HtmlMetaAttributeData extends \java\lang\Object_ {
    public int $id = 0;
    public dynamic $name = null;
    public static bool $jci_HtmlMetaAttributeData = false;

    public static function jclinit(): void {
        if (self::$jci_HtmlMetaAttributeData) {
            return;
        }
        self::$jci_HtmlMetaAttributeData = true;
    }

    public function initFields_HtmlMetaAttributeData(): this {
        return $this;
    }
    public function jinit_HtmlMetaAttributeData_2(int $id, dynamic $value): this {
        $this->jinit_Object_0();
        $this->initFields_HtmlMetaAttributeData();
        $this->name = $value;
        $this->id = $id;
        return $this;
    }
    public function equals_1(dynamic $htmlMetaAttributeData): bool {
        if (($htmlMetaAttributeData->id == $this->id)) {
            return true;
        } else {
            return false;
        }
    }
    public function toString_0(): dynamic {
        return $this->name;
    }
}

<<__DynamicallyCallable>>
function jclinit_HtmlMetaAttributeData(): void {
    \org\allbinary\logic\visual\dhtml\html\head\meta\HtmlMetaAttributeData::jclinit();
}

