// Generated Code Do Not Modify
namespace org\allbinary\graphics\color;

class BasicColorSetUtil extends \java\lang\Object_ {
    public static bool $jci_BasicColorSetUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_BasicColorSetUtil) {
            return;
        }
        self::$jci_BasicColorSetUtil = true;
        self::$instance = (new \org\allbinary\graphics\color\BasicColorSetUtil())->jinit_BasicColorSetUtil_0();
    }

    public function initFields_BasicColorSetUtil(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_BasicColorSetUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_BasicColorSetUtil();
        return $this;
    }
    public function setBasicColorP_2(dynamic $graphics, dynamic $basicColor): void {
        $graphics->setColor_1($basicColor->intValue_0());
    }
    public function setBasicColorP3_3(dynamic $graphics, dynamic $basicColor, int $value): void {
        $graphics->setColor_1($value);
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicColorSetUtil(): void {
    \org\allbinary\graphics\color\BasicColorSetUtil::jclinit();
}

