// Generated Code Do Not Modify
namespace org\allbinary\game\layer\capital;

class HudCapital extends \org\allbinary\game\layer\capital\Capital {
    public dynamic $capitalGraphic = null;
    public static bool $jci_HudCapital = false;

    public static function jclinit(): void {
        if (self::$jci_HudCapital) {
            return;
        }
        self::$jci_HudCapital = true;
    }

    public function initFields_HudCapital(): this {
        return $this;
    }
    public function jinit_HudCapital_1(dynamic $moneyGraphic): this {
        $this->jinit_Capital_0();
        $this->initFields_HudCapital();
        $this->capitalGraphic = $moneyGraphic;
        return $this;
    }
    public function removeMoney_1(int $points): void {
        parent::removeMoney_1($points);
        $this->capitalGraphic->reduce_1($points);
    }
    public function getTotalMoney_0(): int {
        return $this->capitalGraphic->get_0();
    }
    public function addMoney_1(int $points): void {
        parent::addMoney_1($points);
        $this->capitalGraphic->add_1($points);
    }
}

<<__DynamicallyCallable>>
function jclinit_HudCapital(): void {
    \org\allbinary\game\layer\capital\HudCapital::jclinit();
}

