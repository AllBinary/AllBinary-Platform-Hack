// Generated Code Do Not Modify
namespace org\allbinary\graphics\displayable\screen;

class DisplayPointScalar extends \java\lang\Object_ {
    public static bool $jci_DisplayPointScalar = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_DisplayPointScalar) {
            return;
        }
        self::$jci_DisplayPointScalar = true;
        self::$instance = (new \org\allbinary\graphics\displayable\screen\DisplayPointScalar())->jinit_DisplayPointScalar_0();
    }

    public function initFields_DisplayPointScalar(): this {
        return $this;
    }

    public function jinit_DisplayPointScalar_0(): this {
        $this->jinit_Object_0();
        $this->initFields_DisplayPointScalar();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function processX_1(int $value): int {
        return $value;
    }
    public function processY_1(int $value): int {
        return $value;
    }
    public function process_1(dynamic $point): dynamic {
        return $point;
    }
}

<<__DynamicallyCallable>>
function jclinit_DisplayPointScalar(): void {
    \org\allbinary\graphics\displayable\screen\DisplayPointScalar::jclinit();
}

