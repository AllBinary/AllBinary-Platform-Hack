// Generated Code Do Not Modify
namespace org\allbinary\game\paint\help;

class UpdateMyFontProperties extends \java\lang\Object_ {
    public dynamic $actionStringArray = null;
    public dynamic $keymappingBeginWidthArray = null;
    public dynamic $actionStringDeltaXArray = null;
    public dynamic $inputDeltaXArray = null;
    public dynamic $sepArray = null;
    public dynamic $sepWidthArray = null;
    public int $charHeight = 0;
    public static bool $jci_UpdateMyFontProperties = false;

    public static function jclinit(): void {
        if (self::$jci_UpdateMyFontProperties) {
            return;
        }
        self::$jci_UpdateMyFontProperties = true;
    }

    public function initFields_UpdateMyFontProperties(): this {
        $this->actionStringArray = \org\allbinary\logic\string\StringUtil::getInstance_0()->getArrayInstance_0();
        $this->keymappingBeginWidthArray = \org\allbinary\logic\NullUtil::getInstance_0()->NULL_INT_ARRAY;
        $this->actionStringDeltaXArray = \org\allbinary\logic\NullUtil::getInstance_0()->NULL_INT_ARRAY;
        $this->inputDeltaXArray = \org\allbinary\logic\NullUtil::getInstance_0()->NULL_INT_ARRAY_ARRAY;
        $this->sepArray = \org\allbinary\logic\string\StringUtil::getInstance_0()->ONE_EMPTY_STRING_ARRAY_OF_ARRAYS;
        $this->sepWidthArray = \org\allbinary\logic\NullUtil::getInstance_0()->NULL_INT_ARRAY_ARRAY;
        return $this;
    }

    public function jinit_UpdateMyFontProperties_0(): this {
        $this->jinit_Object_0();
        $this->initFields_UpdateMyFontProperties();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_UpdateMyFontProperties(): void {
    \org\allbinary\game\paint\help\UpdateMyFontProperties::jclinit();
}

