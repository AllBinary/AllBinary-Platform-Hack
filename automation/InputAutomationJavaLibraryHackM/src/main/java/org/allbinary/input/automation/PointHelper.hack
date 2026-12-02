// Generated Code Do Not Modify
namespace org\allbinary\input\automation;

class PointHelper extends \java\lang\Object_ {
    public static bool $jci_PointHelper = false;
    public static num $two = 2.0;

    public static function jclinit(): void {
        if (self::$jci_PointHelper) {
            return;
        }
        self::$jci_PointHelper = true;
    }

    public function initFields_PointHelper(): this {
        return $this;
    }
    public function jinit_PointHelper_0(): this {
        $this->jinit_Object_0();
        $this->initFields_PointHelper();
        return $this;
    }
    public static function getCenterPoint_1(dynamic $rectangle): dynamic {
        $x = (((float) ($rectangle->getX_0())) + \JR::ddiv(((float) ($rectangle->getWidth_0())), self::$two));
        $y = (((float) ($rectangle->getY_0())) + \JR::ddiv(((float) ($rectangle->getHeight_0())), self::$two));
        return \org\allbinary\input\automation\PointFactory::getInstance_2(\JR::d2i($x), \JR::d2i($y));
    }
}

<<__DynamicallyCallable>>
function jclinit_PointHelper(): void {
    \org\allbinary\input\automation\PointHelper::jclinit();
}

