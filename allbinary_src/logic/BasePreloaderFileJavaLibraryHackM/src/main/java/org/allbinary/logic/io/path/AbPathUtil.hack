// Generated Code Do Not Modify
namespace org\allbinary\logic\io\path;

class AbPathUtil extends \java\lang\Object_ {
    public dynamic $NO_ABPATH = null;
    public static bool $jci_AbPathUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_AbPathUtil) {
            return;
        }
        self::$jci_AbPathUtil = true;
        self::$instance = (new \org\allbinary\logic\io\path\AbPathUtil())->jinit_AbPathUtil_0();
    }

    public function initFields_AbPathUtil(): this {
        $this->NO_ABPATH = \org\allbinary\logic\io\path\AbPath::createAbPath_0();
        return $this;
    }

    public function jinit_AbPathUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_AbPathUtil();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_AbPathUtil(): void {
    \org\allbinary\logic\io\path\AbPathUtil::jclinit();
}

