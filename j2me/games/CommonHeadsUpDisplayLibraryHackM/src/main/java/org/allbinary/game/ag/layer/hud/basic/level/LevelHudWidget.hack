// Generated Code Do Not Modify
namespace org\allbinary\game\ag\layer\hud\basic\level;

class LevelHudWidget extends \org\allbinary\game\graphics\hud\BasicHud implements \org\allbinary\graphics\paint\PaintableInterface {
    public int $level = 0;
    public int $maxlevel = 0;
    public dynamic $levelString = null;
    public dynamic $levelNumberCharArray = null;
    public int $levelNumberTotalDigits = 0;
    public int $offset = 0;
    public dynamic $primitiveLongUtil = null;
    public static bool $jci_LevelHudWidget = false;

    public static function jclinit(): void {
        if (self::$jci_LevelHudWidget) {
            return;
        }
        self::$jci_LevelHudWidget = true;
    }

    public function initFields_LevelHudWidget(): this {
        $this->levelNumberCharArray = \org\allbinary\logic\NullUtil::getInstance_0()->NULL_CHAR_ARRAY;
        return $this;
    }
    public static function createHud_3(int $maxlevel, int $location, int $direction): dynamic {
        return (new \org\allbinary\game\ag\layer\hud\basic\level\LevelHudWidget())->jinit_LevelHudWidget_3($maxlevel, $location, $direction);
    }
    public function jinit_LevelHudWidget_3(int $maxlevel, int $location, int $direction): this {
        $this->jinit_BasicHud_4($location, $direction, 2, \org\allbinary\graphics\color\BasicColorFactory::getInstance_0()->GREY);
        $this->initFields_LevelHudWidget();
        $this->primitiveLongUtil = \org\allbinary\logic\math\PrimitiveLongUtil::createPowerOfTen_1(1000);
        $LEVEL = 'Lv ';
        $this->levelString = \JS::toCharArray_0($LEVEL);
        $this->maxlevel = $maxlevel;
        $this->level = $maxlevel;
        $this->update_0();
        $this->updateMaxHeight = 14;
        return $this;
    }
    public function updateMeasurement_1(dynamic $graphics): void {
        $font = $graphics->getFont_0();
        $this->updateMaxWidth = \JR::i32($font->getSize_0() * 4);
        $this->offset = \JR::i32($font->charsWidth_3($this->levelString, 0, \JR::alen($this->levelString)) + $font->getSize_0());
        parent::updateMeasurement_1($graphics);
    }
    public function update_0(): void {
        $this->levelNumberCharArray = $this->primitiveLongUtil->getCharArray_1($this->level);
        $this->levelNumberTotalDigits = $this->primitiveLongUtil->getCurrentTotalDigits_0();
    }
    public function setLevel_1(int $level): void {
        $this->level = $level;
        $this->update_0();
    }
    public function nextLevel_0(): void {
        $this->level = \JR::i32($this->level + 1);
        $this->update_0();
    }
    public function previousLevel_0(): void {
        $this->level = \JR::i32($this->level - 1);
        if (($this->level < 0)) {
            $this->level = 0;
        }
        $this->update_0();
    }
    public function isComplete_0(): bool {
        if (($this->level <= $this->maxlevel)) {
            return false;
        } else {
            return true;
        }
    }
    public function paint_1(dynamic $graphics): void {
        parent::paintDX_8($graphics, $this->levelString, 0, \JR::alen($this->levelString), $this->levelNumberCharArray, 0, $this->levelNumberTotalDigits, $this->offset);
    }
    public function paintThreed_1(dynamic $graphics): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_LevelHudWidget(): void {
    \org\allbinary\game\ag\layer\hud\basic\level\LevelHudWidget::jclinit();
}

