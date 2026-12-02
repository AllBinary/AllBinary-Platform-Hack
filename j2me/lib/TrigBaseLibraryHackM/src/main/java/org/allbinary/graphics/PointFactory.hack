// Generated Code Do Not Modify
namespace org\allbinary\graphics;

class PointFactory extends \java\lang\Object_ {
    public dynamic $ZERO_ZERO = null;
    public static bool $jci_PointFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_PointFactory) {
            return;
        }
        self::$jci_PointFactory = true;
        self::$instance = (new \org\allbinary\graphics\PointFactory())->jinit_PointFactory_0();
    }

    public function initFields_PointFactory(): this {
        $this->ZERO_ZERO = $this->createXYZ_3(0, 0, 0);
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function init_0(): void {
    }
    public function jinit_PointFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_PointFactory();
        return $this;
    }
    public function createXY_2(int $x, int $y): dynamic {
        return (new \org\allbinary\graphics\GPoint())->jinit_GPoint_3($x, $y, 0);
    }
    public function createXYZ_3(int $x, int $y, int $z): dynamic {
        return (new \org\allbinary\graphics\GPoint())->jinit_GPoint_3($x, $y, $z);
    }
}

<<__DynamicallyCallable>>
function jclinit_PointFactory(): void {
    \org\allbinary\graphics\PointFactory::jclinit();
}

