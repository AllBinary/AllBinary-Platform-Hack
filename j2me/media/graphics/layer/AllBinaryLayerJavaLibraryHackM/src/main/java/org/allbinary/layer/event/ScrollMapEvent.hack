// Generated Code Do Not Modify
namespace org\allbinary\layer\event;

class ScrollMapEvent extends \org\allbinary\logic\util\event\AllBinaryEventObject {
    public int $dx = 0;
    public int $dy = 0;
    public static bool $jci_ScrollMapEvent = false;

    public static function jclinit(): void {
        if (self::$jci_ScrollMapEvent) {
            return;
        }
        self::$jci_ScrollMapEvent = true;
    }

    public function initFields_ScrollMapEvent(): this {
        return $this;
    }
    public function jinit_ScrollMapEvent_1(dynamic $anyType): this {
        $this->jinit_AllBinaryEventObject_1($anyType);
        $this->initFields_ScrollMapEvent();
        return $this;
    }
    public function setDx_1(int $dx): void {
        $this->dx = $dx;
    }
    public function getDx_0(): int {
        return $this->dx;
    }
    public function setDy_1(int $dy): void {
        $this->dy = $dy;
    }
    public function getDy_0(): int {
        return $this->dy;
    }
    public function setDxDy_2(int $dx, int $dy): void {
        $this->dx = $dx;
        $this->dy = $dy;
    }
}

<<__DynamicallyCallable>>
function jclinit_ScrollMapEvent(): void {
    \org\allbinary\layer\event\ScrollMapEvent::jclinit();
}

