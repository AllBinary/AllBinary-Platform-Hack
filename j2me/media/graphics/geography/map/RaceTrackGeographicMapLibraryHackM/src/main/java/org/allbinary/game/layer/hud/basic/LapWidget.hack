// Generated Code Do Not Modify
namespace org\allbinary\game\layer\hud\basic;

class LapWidget extends \org\allbinary\game\graphics\hud\BasicHud {
    public dynamic $LAP_STR = null;
    public dynamic $OF_STR = null;
    public dynamic $string = null;
    public static bool $jci_LapWidget = false;

    public static function jclinit(): void {
        if (self::$jci_LapWidget) {
            return;
        }
        self::$jci_LapWidget = true;
    }

    public function initFields_LapWidget(): this {
        $this->LAP_STR = 'Lap ';
        $this->OF_STR = ' of ';
        $this->string = \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
        return $this;
    }
    public function jinit_LapWidget_3(int $location, int $direction, dynamic $basicColor): this {
        $this->jinit_BasicHud_4($location, $direction, 2, $basicColor);
        $this->initFields_LapWidget();
        $this->updateMaxHeight = 15;
        $this->updateMaxWidth = 40;
        return $this;
    }
    public function update_1(dynamic $lapInfo): void {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->delete_2(0, $stringBuffer->length_0());
        $stringBuffer->append_1($this->LAP_STR);
        $stringBuffer->appendint_1($lapInfo->getCurrentLap_0());
        $stringBuffer->append_1($this->OF_STR);
        $stringBuffer->appendint_1($lapInfo->getTotalLaps_0());
        $this->string = $stringBuffer->toString_0();
    }
    public function paint_1(dynamic $graphics): void {
        parent::paintString_2($graphics, $this->string);
    }
}

<<__DynamicallyCallable>>
function jclinit_LapWidget(): void {
    \org\allbinary\game\layer\hud\basic\LapWidget::jclinit();
}

