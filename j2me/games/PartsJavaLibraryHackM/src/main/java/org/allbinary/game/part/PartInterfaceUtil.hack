// Generated Code Do Not Modify
namespace org\allbinary\game\part;

class PartInterfaceUtil extends \java\lang\Object_ {
    public static bool $jci_PartInterfaceUtil = false;
    public static dynamic $SINGLETON = null;

    public static function jclinit(): void {
        if (self::$jci_PartInterfaceUtil) {
            return;
        }
        self::$jci_PartInterfaceUtil = true;
        self::$SINGLETON = \JR::newArray(0, null);
    }

    public function initFields_PartInterfaceUtil(): this {
        return $this;
    }

    public function jinit_PartInterfaceUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_PartInterfaceUtil();
        return $this;
    }
    public static function getZeroArray_0(): dynamic {
        return self::$SINGLETON;
    }
}

<<__DynamicallyCallable>>
function jclinit_PartInterfaceUtil(): void {
    \org\allbinary\game\part\PartInterfaceUtil::jclinit();
}

