// Generated Code Do Not Modify
namespace org\allbinary\game\ag\layer\hud\basic;

class NumberStringHud extends \org\allbinary\game\graphics\hud\BasicHud implements \org\allbinary\graphics\paint\PaintableInterface {
    public dynamic $primitiveLongUtil = null;
    public dynamic $prependString = null;
    public dynamic $PREPEND_STRING = null;
    public int $value = 0;
    public int $max = 0;
    public int $offset = 0;
    public dynamic $valueString = null;
    public int $valueTotalDigits = 0;
    public static bool $jci_NumberStringHud = false;

    public static function jclinit(): void {
        if (self::$jci_NumberStringHud) {
            return;
        }
        self::$jci_NumberStringHud = true;
    }

    public function initFields_NumberStringHud(): this {
        return $this;
    }
    public function jinit_NumberStringHud_6(dynamic $prependString, int $max, int $location, int $direction, int $bufferZone, dynamic $basicColor): this {
        $this->jinit_BasicHud_4($location, $direction, $bufferZone, $basicColor);
        $this->initFields_NumberStringHud();
        $this->prependString = $prependString;
        $this->PREPEND_STRING = \JS::toCharArray_0($prependString);
        $this->valueString = \org\allbinary\logic\math\PrimitiveLongSingleton::getInstance_0()->NUMBER_CHAR_ARRAYS->a[0];
        $this->primitiveLongUtil = \org\allbinary\logic\math\PrimitiveLongUtil::createPowerOfTen_1(\JR::i32($max + 1));
        $this->max = $max;
        $this->value = 0;
        if (($direction == 0)) {
            throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_1(\org\allbinary\game\graphics\hud\BasicHudFactory::getInstance_0()->DIRECTION_EXCEPTION));
        }
        return $this;
    }
    public function updateMeasurement_1(dynamic $graphics): void {
        $font = $graphics->getFont_0();
        $this->offset = \JR::i32($font->stringWidth_1($this->prependString) + \org\allbinary\graphics\font\MyFontProcessor::defaultCharWidth_1($font));
        parent::updateMeasurement_1($graphics);
    }
    public function get_0(): int {
        return $this->value;
    }
    public function add_1(int $value): void {
        $this->set_1(\JR::i32($this->value + $value));
    }
    public function set_1(int $value): void {
        $this->value = $value;
        if (($this->value > $this->max)) {
            $this->value = 0;
        }
        $this->valueString = $this->primitiveLongUtil->getCharArray_1($this->value);
        $this->valueTotalDigits = $this->primitiveLongUtil->getCurrentTotalDigits_0();
    }
    public function reduce_1(int $value): void {
        $this->set_1(\JR::i32($this->value - $value));
    }
    public function paint_1(dynamic $graphics): void {
        parent::paintDX_8($graphics, $this->PREPEND_STRING, 0, \JR::alen($this->PREPEND_STRING), $this->valueString, 0, $this->valueTotalDigits, $this->offset);
    }
    public function paintXY_3(dynamic $graphics, int $x, int $y): void {
        $this->myFontProcessor->process_1($graphics);
        $charArray = $this->PREPEND_STRING;
        $len = \JR::alen($this->PREPEND_STRING);
        $charArray2 = $this->valueString;
        $len2 = $this->valueTotalDigits;
        $this->basicSetColorUtil->setBasicColorP_2($graphics, $this->getBasicColorP_0());
        $graphics->drawChars_6($charArray, 0, $len, $x, $y, 0);
        $graphics->drawChars_6($charArray2, 0, $len2, \JR::i32($x - $this->offset), $y, 0);
    }
    public function paintThreed_1(dynamic $graphics): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_NumberStringHud(): void {
    \org\allbinary\game\ag\layer\hud\basic\NumberStringHud::jclinit();
}

