// Generated Code Do Not Modify
namespace org\allbinary\game\ag\layer\hud\basic\life;

class LivesHudWidget extends \org\allbinary\game\graphics\hud\BasicHud implements \org\allbinary\graphics\paint\PaintableInterface {
    public dynamic $lifeInterface = null;
    public dynamic $xArray = null;
    public dynamic $animationInterface = null;
    public static bool $jci_LivesHudWidget = false;

    public static function jclinit(): void {
        if (self::$jci_LivesHudWidget) {
            return;
        }
        self::$jci_LivesHudWidget = true;
    }

    public function initFields_LivesHudWidget(): this {
        return $this;
    }
    public function jinit_LivesHudWidget_4(dynamic $animationInterface, dynamic $lifeInterface, int $location, int $direction): this {
        $this->jinit_BasicHud_4($location, $direction, 2, \org\allbinary\graphics\color\BasicColorFactory::getInstance_0()->WHITE);
        $this->initFields_LivesHudWidget();
        $this->lifeInterface = $lifeInterface;
        $size = $this->getLifeInterface_0()->getMaxlives_0();
        $this->xArray = \JR::newArray($size, 0);
        $this->animationInterface = $animationInterface;
        $this->updateMaxWidth = \JR::i32($this->lifeInterface->getMaxlives_0() * 16);
        $this->updateMaxHeight = 16;
        return $this;
    }
    public function updateMeasurement_1(dynamic $graphics): void {
        parent::updateMeasurement_1($graphics);
        $maxLives = $this->getLifeInterface_0()->getMaxlives_0();
        $index = 0;
        for (; ($index < $maxLives); $index = \JR::i32($index + 1)) {
            $this->xArray->a[$index] = \JR::i32($this->getX_0() + (\JR::i32($index * 16)));
        }
    }
    public function onDisplayChangeEvent_1(dynamic $displayChangeEvent): void {
        parent::onDisplayChangeEvent_1($displayChangeEvent);
        $this->myFontProcessor = $this->updateMyFontProcessor;
    }
    public function setX_1(int $x): void {
        parent::setX_1($x);
        $this->myFontProcessor = $this->updateMyFontProcessor;
    }
    public function paint_1(dynamic $graphics): void {
        $this->myFontProcessor->process_1($graphics);
        $index = $this->getLifeInterface_0()->get_0();
        for (; (\JR::preIncI(inout $index, -1, 'INT') >= 0); ) {
            $this->animationInterface->paintXY_3($graphics, $this->xArray->a[$index], $this->getY_0());
        }
    }
    public function paintThreed_1(dynamic $graphics): void {
    }
    public function getLifeInterface_0(): dynamic {
        return $this->lifeInterface;
    }
}

<<__DynamicallyCallable>>
function jclinit_LivesHudWidget(): void {
    \org\allbinary\game\ag\layer\hud\basic\life\LivesHudWidget::jclinit();
}

