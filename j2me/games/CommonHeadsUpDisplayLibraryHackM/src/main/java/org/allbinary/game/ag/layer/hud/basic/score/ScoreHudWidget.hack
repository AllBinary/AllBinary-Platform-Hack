// Generated Code Do Not Modify
namespace org\allbinary\game\ag\layer\hud\basic\score;

class ScoreHudWidget extends \org\allbinary\game\ag\layer\hud\basic\NumberStringHud {
    public static bool $jci_ScoreHudWidget = false;

    public static function jclinit(): void {
        if (self::$jci_ScoreHudWidget) {
            return;
        }
        self::$jci_ScoreHudWidget = true;
    }

    public function initFields_ScoreHudWidget(): this {
        return $this;
    }
    public static function getInstance_3(int $maxscore, int $location, int $direction): dynamic {
        return (new \org\allbinary\game\ag\layer\hud\basic\score\ScoreHudWidget())->jinit_ScoreHudWidget_5($maxscore, $location, $direction, 2, \org\allbinary\graphics\color\BasicColorFactory::getInstance_0()->GREY);
    }
    public function jinit_ScoreHudWidget_5(int $maxscore, int $location, int $direction, int $bufferZone, dynamic $basicColor): this {
        $this->jinit_NumberStringHud_6('Pts ', $maxscore, $location, $direction, $bufferZone, $basicColor);
        $this->initFields_ScoreHudWidget();
        $this->updateMaxHeight = 14;
        return $this;
    }
    public function updateMeasurement_1(dynamic $graphics): void {
        $font = $graphics->getFont_0();
        $this->updateMaxWidth = \JR::i32($font->getSize_0() * 5);
        parent::updateMeasurement_1($graphics);
    }
}

<<__DynamicallyCallable>>
function jclinit_ScoreHudWidget(): void {
    \org\allbinary\game\ag\layer\hud\basic\score\ScoreHudWidget::jclinit();
}

