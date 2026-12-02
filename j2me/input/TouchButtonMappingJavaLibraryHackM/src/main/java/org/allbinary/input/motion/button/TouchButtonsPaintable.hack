// Generated Code Do Not Modify
namespace org\allbinary\input\motion\button;

class TouchButtonsPaintable extends \org\allbinary\graphics\paint\Paintable {
    public dynamic $foregroundBasicColor = null;
    public int $foregroundColor = 0;
    public dynamic $basicSetColorUtil = null;
    public dynamic $touchButtonFactory = null;
    public static bool $jci_TouchButtonsPaintable = false;

    public static function jclinit(): void {
        if (self::$jci_TouchButtonsPaintable) {
            return;
        }
        self::$jci_TouchButtonsPaintable = true;
    }

    public function initFields_TouchButtonsPaintable(): this {
        $this->basicSetColorUtil = \org\allbinary\graphics\color\BasicColorSetUtil::getInstance_0();
        $this->touchButtonFactory = \org\allbinary\input\motion\button\TouchButtonFactory::getInstance_0();
        return $this;
    }
    public function jinit_TouchButtonsPaintable_1(dynamic $basicColor): this {
        $this->jinit_Paintable_0();
        $this->initFields_TouchButtonsPaintable();
        $this->foregroundBasicColor = $basicColor;
        $this->foregroundColor = $basicColor->intValue_0();
        return $this;
    }
    public function paint_1(dynamic $graphics): void {
        $list = $this->touchButtonFactory->getList_0();
        $this->basicSetColorUtil->setBasicColorP3_3($graphics, $this->foregroundBasicColor, $this->foregroundColor);
        $touchButton = \JR::nul();
        $index = $list->size_0();
        for (; (\JR::preIncI(inout $index, -1, 'INT') >= 0); ) {
            $touchButton = $list->objectArray->a[$index];
            $touchButton->paint_1($graphics);
        }
        $index = $list->size_0();
        for (; (\JR::preIncI(inout $index, -1, 'INT') >= 0); ) {
            $touchButton = $list->objectArray->a[$index];
            $touchButton->paintHint_1($graphics);
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_TouchButtonsPaintable(): void {
    \org\allbinary\input\motion\button\TouchButtonsPaintable::jclinit();
}

