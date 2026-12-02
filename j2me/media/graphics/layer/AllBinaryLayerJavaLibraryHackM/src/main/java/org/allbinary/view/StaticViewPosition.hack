// Generated Code Do Not Modify
namespace org\allbinary\view;

class StaticViewPosition extends \org\allbinary\view\ViewPosition {
    public static bool $jci_StaticViewPosition = false;

    public static function jclinit(): void {
        if (self::$jci_StaticViewPosition) {
            return;
        }
        self::$jci_StaticViewPosition = true;
    }

    public function initFields_StaticViewPosition(): this {
        return $this;
    }
    public function jinit_StaticViewPosition_3(int $x, int $y, int $z): this {
        $this->jinit_ViewPosition_3($x, $y, $z);
        $this->initFields_StaticViewPosition();
        return $this;
    }
    public function getX_0(): int {
        return $this->getRawX_0();
    }
    public function getY_0(): int {
        return $this->getRawY_0();
    }
    public function getZ_0(): int {
        return $this->getRawZ_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_StaticViewPosition(): void {
    \org\allbinary\view\StaticViewPosition::jclinit();
}

