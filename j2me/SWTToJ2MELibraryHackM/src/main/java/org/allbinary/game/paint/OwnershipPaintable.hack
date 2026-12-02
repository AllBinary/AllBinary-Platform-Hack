// Generated Code Do Not Modify
namespace org\allbinary\game\paint;

class OwnershipPaintable extends \org\allbinary\graphics\paint\Paintable implements \org\allbinary\graphics\font\UpdateMyFontInterface {
    public dynamic $logUtil = null;
    public dynamic $displayInfo = null;
    public dynamic $myFontProcessor = null;
    public dynamic $COPYRIGHT = null;
    public dynamic $basicColor = null;
    public int $color = 0;
    public int $anchor = 0;
    public int $COPYRIGHT_Y = 0;
    public int $beginWidth = 0;
    public static bool $jci_OwnershipPaintable = false;

    public static function jclinit(): void {
        if (self::$jci_OwnershipPaintable) {
            return;
        }
        self::$jci_OwnershipPaintable = true;
    }

    public function initFields_OwnershipPaintable(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->displayInfo = \org\allbinary\graphics\displayable\DisplayInfoSingleton::getInstance_0();
        $this->myFontProcessor = (new \org\allbinary\graphics\font\UpdateMyFontProcessor())->jinit_UpdateMyFontProcessor_1($this);
        $this->COPYRIGHT = 'AllBinary Copyright (c) 2011';
        $this->basicColor = \org\allbinary\graphics\color\BasicColorFactory::getInstance_0()->WHITE;
        $this->color = $this->basicColor->intValue_0();
        $this->anchor = \org\allbinary\graphics\Anchor::$TOP_LEFT;
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return (new \org\allbinary\game\paint\OwnershipPaintable())->jinit_OwnershipPaintable_0();
    }
    public function jinit_OwnershipPaintable_0(): this {
        $this->jinit_Paintable_0();
        $this->initFields_OwnershipPaintable();
        return $this;
    }
    public function updateMeasurement_1(dynamic $graphics): void {
        $font = $graphics->getFont_0();
        $this->COPYRIGHT_Y = \JR::i32(2 * $font->getHeight_0());
        $this->beginWidth = (\JR::shr($font->stringWidth_1($this->COPYRIGHT), 1));
        $this->myFontProcessor = \org\allbinary\graphics\font\MyFontProcessor::getInstance_0();
    }
    public function setBasicColorP_1(dynamic $basicColor): void {
        $this->basicColor = $basicColor;
        $this->color = $basicColor->intValue_0();
    }
    public function getBasicColorP_0(): dynamic {
        return $this->basicColor;
    }
    public function paint_1(dynamic $graphics): void {
        $this->myFontProcessor->process_1($graphics);
        $graphics->setColor_1($this->color);
        $halfWidth = $this->displayInfo->getLastHalfWidth_0();
        $height = $this->displayInfo->getLastHeight_0();
        $graphics->drawString_4($this->COPYRIGHT, \JR::i32($halfWidth - $this->beginWidth), \JR::i32($height - $this->COPYRIGHT_Y), $this->anchor);
    }
}

<<__DynamicallyCallable>>
function jclinit_OwnershipPaintable(): void {
    \org\allbinary\game\paint\OwnershipPaintable::jclinit();
}

