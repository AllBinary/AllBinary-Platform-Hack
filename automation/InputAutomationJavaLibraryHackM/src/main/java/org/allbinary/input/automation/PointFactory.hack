// Generated Code Do Not Modify
namespace org\allbinary\input\automation;

class PointFactory extends \java\lang\Object_ {
    public static bool $jci_PointFactory = false;
    public static dynamic $pointArray = null;

    public static function jclinit(): void {
        if (self::$jci_PointFactory) {
            return;
        }
        self::$jci_PointFactory = true;
        self::$pointArray = \JR::newArray2(3000, 3000, null);
    }

    public function initFields_PointFactory(): this {
        return $this;
    }
    public function jinit_PointFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_PointFactory();
        return $this;
    }
    public static function getInstance_2(int $x, int $y): dynamic {
        $point = self::$pointArray->a[$x]->a[$y];
        if (($point === null)) {
            self::$pointArray->a[$x]->a[$y] = (new \org\allbinary\input\automation\Point())->jinit_Point_2($x, $y);
            $point = self::$pointArray->a[$x]->a[$y];
        }
        return $point;
    }
}

<<__DynamicallyCallable>>
function jclinit_PointFactory(): void {
    \org\allbinary\input\automation\PointFactory::jclinit();
}

