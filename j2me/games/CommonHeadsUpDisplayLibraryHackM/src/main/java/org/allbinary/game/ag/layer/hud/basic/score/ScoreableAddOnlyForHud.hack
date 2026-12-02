// Generated Code Do Not Modify
namespace org\allbinary\game\ag\layer\hud\basic\score;

class ScoreableAddOnlyForHud extends \org\allbinary\game\score\Scoreable {
    public dynamic $scoreHudWidget = null;
    public static bool $jci_ScoreableAddOnlyForHud = false;

    public static function jclinit(): void {
        if (self::$jci_ScoreableAddOnlyForHud) {
            return;
        }
        self::$jci_ScoreableAddOnlyForHud = true;
    }

    public function initFields_ScoreableAddOnlyForHud(): this {
        return $this;
    }
    public function jinit_ScoreableAddOnlyForHud_1(dynamic $scoreVectorGraphic): this {
        $this->jinit_Scoreable_1(0);
        $this->initFields_ScoreableAddOnlyForHud();
        $this->scoreHudWidget = $scoreVectorGraphic;
        $this->getScoreHudWidget_0()->set_1(0);
        return $this;
    }
    public function removePoints_1(int $points): void {
    }
    public function addPoints_1(int $points): void {
        parent::addPoints_1($points);
        $this->getScoreHudWidget_0()->add_1($points);
    }
    public function getScoreHudWidget_0(): dynamic {
        return $this->scoreHudWidget;
    }
}

<<__DynamicallyCallable>>
function jclinit_ScoreableAddOnlyForHud(): void {
    \org\allbinary\game\ag\layer\hud\basic\score\ScoreableAddOnlyForHud::jclinit();
}

