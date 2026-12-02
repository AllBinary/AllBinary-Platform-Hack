// Generated Code Do Not Modify
namespace org\allbinary\graphics\displayable;

class BaseScalable extends \java\lang\Object_ implements \org\allbinary\graphics\displayable\ScalableListener {
    public static bool $jci_BaseScalable = false;

    public static function jclinit(): void {
        if (self::$jci_BaseScalable) {
            return;
        }
        self::$jci_BaseScalable = true;
    }

    public function initFields_BaseScalable(): this {
        return $this;
    }

    public function jinit_BaseScalable_0(): this {
        $this->jinit_Object_0();
        $this->initFields_BaseScalable();
        return $this;
    }
    public function getRatio_1(num $ratio): num {
        return 1.0;
    }
    public function getLeft_1(int $xOffset): int {
        return -1;
    }
    public function getTop_1(int $yOffset): int {
        return -1;
    }
    public function scale_1(num $ratio): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_BaseScalable(): void {
    \org\allbinary\graphics\displayable\BaseScalable::jclinit();
}

