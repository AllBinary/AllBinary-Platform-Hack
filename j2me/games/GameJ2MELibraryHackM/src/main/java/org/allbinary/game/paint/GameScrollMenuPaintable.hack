// Generated Code Do Not Modify
namespace org\allbinary\game\paint;

class GameScrollMenuPaintable extends \org\allbinary\game\paint\BasicGameDemoPaintable implements \org\allbinary\graphics\color\ColorChangeListener {
    public static bool $jci_GameScrollMenuPaintable = false;

    public static function jclinit(): void {
        if (self::$jci_GameScrollMenuPaintable) {
            return;
        }
        self::$jci_GameScrollMenuPaintable = true;
    }

    public function initFields_GameScrollMenuPaintable(): this {
        return $this;
    }
    public function jinit_GameScrollMenuPaintable_4(dynamic $mainDemoStatePaintable, dynamic $ownershipPaintable, dynamic $helpPaintableInterface, dynamic $basicColor): this {
        $this->jinit_BasicGameDemoPaintable_3($mainDemoStatePaintable, $ownershipPaintable, $helpPaintableInterface);
        $this->initFields_GameScrollMenuPaintable();
        $this->setColor_1($basicColor);
        \org\allbinary\graphics\color\ColorChangeEventHandler::getInstance_0()->addListenerInterface_1($this);
        return $this;
    }
    public function setState_1(int $state): void {
        $this->setCurrentStatePaintable_1($this->getMainDemoStatePaintable_0());
    }
    public function onEvent_1(dynamic $eventObject): void {
    }
    public function setColor_1(dynamic $basicColor): void {
        $mainGameDemoStatePaintable = $this->getMainDemoStatePaintable_0();
        $formPaintable = $mainGameDemoStatePaintable->getMenuPaintableInterface_0();
        $scrollSelectionForm = $formPaintable->getForm_0();
        $mainGameDemoStatePaintable->getOwnershipPaintableInterface_0()->setBasicColorP_1($basicColor);
        $scrollSelectionForm->setButtonBasicColor_1($basicColor);
        $item = \JR::nul();
        $stringComponent = \JR::nul();
        $index = \JR::i32($scrollSelectionForm->size_0() - 1);
        for (; ($index >= 0); $index = \JR::i32($index - 1)) {
            $item = $scrollSelectionForm->get_1($index);
            $stringComponent = $item->getLabelStringComponent_0();
            if (($stringComponent !== null)) {
                $stringComponent->setForegroundBasicColor_1($basicColor);
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_GameScrollMenuPaintable(): void {
    \org\allbinary\game\paint\GameScrollMenuPaintable::jclinit();
}

