// Generated Code Do Not Modify
namespace org\allbinary\game\layer;

class SWTUtil extends \java\lang\Object_ {
    public static bool $jci_SWTUtil = false;
    public static bool $isSWT = false;
    public static dynamic $SWT = 'SWT';

    public static function jclinit(): void {
        if (self::$jci_SWTUtil) {
            return;
        }
        self::$jci_SWTUtil = true;
    }

    public function initFields_SWTUtil(): this {
        return $this;
    }

    public function jinit_SWTUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_SWTUtil();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_SWTUtil(): void {
    \org\allbinary\game\layer\SWTUtil::jclinit();
}

