// Generated Code Do Not Modify
namespace org\allbinary\data\tree\dom;

class ToDomHelper extends \java\lang\Object_ {
    public static bool $jci_ToDomHelper = false;

    public static function jclinit(): void {
        if (self::$jci_ToDomHelper) {
            return;
        }
        self::$jci_ToDomHelper = true;
    }

    public function initFields_ToDomHelper(): this {
        return $this;
    }
    public function jinit_ToDomHelper_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ToDomHelper();
        return $this;
    }
    public static function convertNull_1(dynamic $value): dynamic {
        if (($value === null)) {
            $value = \org\allbinary\logic\string\StringUtil::getInstance_0()->NULL_STRING;
        }
        return $value;
    }
}

<<__DynamicallyCallable>>
function jclinit_ToDomHelper(): void {
    \org\allbinary\data\tree\dom\ToDomHelper::jclinit();
}

