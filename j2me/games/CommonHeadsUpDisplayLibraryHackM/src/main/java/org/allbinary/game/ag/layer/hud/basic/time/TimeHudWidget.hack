// Generated Code Do Not Modify
namespace org\allbinary\game\ag\layer\hud\basic\time;

class TimeHudWidget extends \org\allbinary\game\graphics\hud\BasicHud {
    public dynamic $TIME_STRING = null;
    public dynamic $TIME_CHAR_ARRAY = null;
    public int $offset = 0;
    public dynamic $string = null;
    public int $totalDigits = 0;
    public dynamic $timer = null;
    public static bool $jci_TimeHudWidget = false;

    public static function jclinit(): void {
        if (self::$jci_TimeHudWidget) {
            return;
        }
        self::$jci_TimeHudWidget = true;
    }

    public function initFields_TimeHudWidget(): this {
        $this->TIME_STRING = 'Time ';
        $this->TIME_CHAR_ARRAY = \JR::arr(vec[84, 105, 109, 101, 32]);
        $this->string = \org\allbinary\logic\math\PrimitiveLongSingleton::getInstance_0()->ZERO;
        $this->totalDigits = 1;
        return $this;
    }
    public static function getInstance_4(int $location, int $direction, dynamic $basicColor, dynamic $timer): dynamic {
        return (new \org\allbinary\game\ag\layer\hud\basic\time\TimeHudWidget())->jinit_TimeHudWidget_5($location, $direction, 2, $basicColor, $timer);
    }
    public function jinit_TimeHudWidget_5(int $location, int $direction, int $bufferZone, dynamic $basicColor, dynamic $timer): this {
        $this->jinit_BasicHud_4($location, $direction, $bufferZone, $basicColor);
        $this->initFields_TimeHudWidget();
        $this->timer = $timer;
        $this->set_0();
        $this->updateMaxHeight = 14;
        return $this;
    }
    public function updateMeasurement_1(dynamic $graphics): void {
        $font = $graphics->getFont_0();
        $this->updateMaxWidth = \JR::i32($font->getSize_0() * 5);
        $this->offset = \JR::i32($font->stringWidth_1($this->TIME_STRING) + \org\allbinary\graphics\font\MyFontProcessor::defaultStringWidth_2($font, 3));
        parent::updateMeasurement_1($graphics);
    }
    public function update_0(): void {
        $this->timer->update_0();
        $this->set_0();
    }
    public function set_0(): void {
        $this->string = $this->timer->getTimeChars_0();
        $this->totalDigits = $this->timer->getCurrentTotalDigits_0();
    }
    public function getTimer_0(): dynamic {
        return $this->timer;
    }
    public function paint_1(dynamic $graphics): void {
        parent::paintDX_8($graphics, $this->TIME_CHAR_ARRAY, 0, \JR::alen($this->TIME_CHAR_ARRAY), $this->string, 0, $this->totalDigits, $this->offset);
    }
}

<<__DynamicallyCallable>>
function jclinit_TimeHudWidget(): void {
    \org\allbinary\game\ag\layer\hud\basic\time\TimeHudWidget::jclinit();
}

