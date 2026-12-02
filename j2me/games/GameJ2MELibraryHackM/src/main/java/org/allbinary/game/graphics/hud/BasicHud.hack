// Generated Code Do Not Modify
namespace org\allbinary\game\graphics\hud;

class BasicHud extends \java\lang\Object_ implements \org\allbinary\graphics\font\UpdateMyFontInterface {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $canvasStrings = null;
    public dynamic $basicSetColorUtil = null;
    public dynamic $displayInfo = null;
    public dynamic $updateMyFontProcessor = null;
    public dynamic $myFontProcessor = null;
    public int $location = 0;
    public int $direction = 0;
    public int $bufferZone = 0;
    public int $bufferZoneY = 0;
    public dynamic $hudGraphicsPosition = null;
    public int $x = 0;
    public int $y = 0;
    public dynamic $basicColor = null;
    public int $color = 0;
    public int $updateMaxWidth = 0;
    public int $updateMaxHeight = 0;
    public int $offsetY = 0;
    public static bool $jci_BasicHud = false;

    public static function jclinit(): void {
        if (self::$jci_BasicHud) {
            return;
        }
        self::$jci_BasicHud = true;
    }

    public function initFields_BasicHud(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->canvasStrings = \org\allbinary\graphics\displayable\CanvasStrings::getInstance_0();
        $this->basicSetColorUtil = \org\allbinary\graphics\color\BasicColorSetUtil::getInstance_0();
        $this->displayInfo = \org\allbinary\graphics\displayable\DisplayInfoSingleton::getInstance_0();
        $this->updateMyFontProcessor = (new \org\allbinary\graphics\font\UpdateMyFontProcessor())->jinit_UpdateMyFontProcessor_1($this);
        $this->myFontProcessor = $this->updateMyFontProcessor;
        $this->hudGraphicsPosition = \org\allbinary\game\graphics\hud\HudGraphicsPosition::$NULL_HUD_GRAPHICS_POSITION;
        $this->basicColor = \org\allbinary\graphics\color\BasicColorFactory::getInstance_0()->BLACK;
        return $this;
    }
    public function jinit_BasicHud_4(int $location, int $direction, int $bufferZone, dynamic $basicColor): this {
        $this->jinit_Object_0();
        $this->initFields_BasicHud();
        $this->setLocation_1($location);
        $this->setDirection_1($direction);
        $this->setBufferZone_1($bufferZone);
        $this->onDisplayChangeEvent_1(\org\allbinary\graphics\displayable\DisplayInfoSingleton::getInstance_0()->displayChangeEvent);
        $this->setBasicColorP_1($basicColor);
        $this->color = $basicColor->intValue_0();
        return $this;
    }
    public function updateMeasurement_1(dynamic $graphics): void {
        try {
            $this->hudGraphicsPosition = $this->getHudGraphicsPositionWH_4($this->displayInfo->getLastWidth_0(), $this->displayInfo->getLastHeight_0(), $this->updateMaxWidth, $this->updateMaxHeight);
            $this->x = $this->hudGraphicsPosition->getPoint_0()->getX_0();
            $this->setY_1($this->hudGraphicsPosition->getPoint_0()->getY_0());
        } catch (\Throwable $jxN71443) {
            $jcN71443 = \JR::caught($jxN71443);
            if (($jcN71443 is \java\lang\Exception)) {
                $e = $jcN71443;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            $this->logUtil->put_4($commonStrings->EXCEPTION, $this, $this->canvasStrings->ON_DISPLAY_CHANGE_EVENT, $e);
            } else {
                throw $jxN71443;
            }
        }
        $this->myFontProcessor = \org\allbinary\graphics\font\MyFontProcessor::getInstance_0();
    }
    public function getLocation_0(): int {
        return $this->location;
    }
    public function getDirection_0(): int {
        return $this->direction;
    }
    public function getHudGraphicsPositionWH_4(int $width, int $height, int $maxWidth, int $maxHeight): dynamic {
        $x = 0;
        $y = 0;
        $anchor = 0;
        $basicHudFactory = \org\allbinary\game\graphics\hud\BasicHudFactory::getInstance_0();
        if (($basicHudFactory->BOTTOMLEFT == $this->getLocation_0())) {
            $x = \JR::i32($this->bufferZone + 2);
            $y = \JR::i32(\JR::i32($height - $maxHeight) - $this->bufferZone);
            $anchor = \JR::bitop('BINARY_AND', \javax\microedition\lcdui\Graphics::$BOTTOM, \javax\microedition\lcdui\Graphics::$LEFT);
        } else if (($basicHudFactory->BOTTOMRIGHT == $this->getLocation_0())) {
            $x = \JR::i32($width - $maxWidth);
            $y = \JR::i32(\JR::i32($height - $maxHeight) - $this->bufferZone);
            $anchor = \JR::bitop('BINARY_AND', \javax\microedition\lcdui\Graphics::$BOTTOM, \javax\microedition\lcdui\Graphics::$RIGHT);
        } else if (($basicHudFactory->TOPLEFT == $this->getLocation_0())) {
            $x = \JR::i32($this->bufferZone + 2);
            $y = $this->bufferZoneY;
            $anchor = \org\allbinary\graphics\Anchor::$TOP_LEFT;
        } else if (($basicHudFactory->TOPRIGHT == $this->getLocation_0())) {
            $x = \JR::i32($width - $maxWidth);
            $y = $this->bufferZoneY;
            $anchor = \JR::bitop('BINARY_AND', \javax\microedition\lcdui\Graphics::$TOP, \javax\microedition\lcdui\Graphics::$RIGHT);
        } else if (($basicHudFactory->TOPCENTER == $this->getLocation_0())) {
            $x = (\JR::idiv((\JR::i32($width - $maxWidth)), 2));
            $y = $this->bufferZoneY;
            $anchor = (\javax\microedition\lcdui\Graphics::$TOP & \javax\microedition\lcdui\Graphics::$HCENTER);
        } else if (($basicHudFactory->BOTTOMCENTER == $this->getLocation_0())) {
            $x = (\JR::idiv((\JR::i32($width - $maxWidth)), 2));
            $y = \JR::i32(\JR::i32($height - $maxHeight) - $this->bufferZone);
            $anchor = (\javax\microedition\lcdui\Graphics::$BOTTOM & \javax\microedition\lcdui\Graphics::$HCENTER);
        } else if (($basicHudFactory->ABSOLUTE == $this->getLocation_0())) {
            $x = $maxHeight;
            $y = $maxWidth;
            $anchor = 0;
        }
        return (new \org\allbinary\game\graphics\hud\HudGraphicsPosition())->jinit_HudGraphicsPosition_2($this->getPoint_2($x, $y), $anchor);
    }
    public function onEvent_1(dynamic $eventObject): void {
        \org\allbinary\logic\communication\log\ForcedLogUtil::log_2(\org\allbinary\logic\util\event\EventStrings::getInstance_0()->PERFORMANCE_MESSAGE, $this);
    }
    public function onDisplayChangeEvent_1(dynamic $displayChangeEvent): void {
        $this->myFontProcessor = $this->updateMyFontProcessor;
    }
    public function getPoint_2(int $x, int $y): dynamic {
        return \org\allbinary\graphics\PointFactory::getInstance_0()->createXY_2($x, $y);
    }
    public function getBufferZone_0(): int {
        return $this->bufferZone;
    }
    public function setBufferZone_1(int $bufferZone): void {
        $this->bufferZone = $bufferZone;
        if (\org\allbinary\J2MEUtil::isHTML_0()) {
            $this->bufferZoneY = $this->bufferZone;
        } else {
            $this->bufferZoneY = \JR::i32($this->bufferZone + 5);
        }
    }
    public function setLocation_1(int $location): void {
        $this->location = $location;
    }
    public function setDirection_1(int $direction): void {
        $this->direction = $direction;
    }
    public function getHudGraphicsPosition_0(): dynamic {
        return $this->hudGraphicsPosition;
    }
    public function getColor_0(): int {
        return $this->color;
    }
    public function getX_0(): int {
        return $this->x;
    }
    public function setX_1(int $x): void {
        $this->x = $x;
    }
    public function setBasicColorP_1(dynamic $basicColor): void {
        $this->basicColor = $basicColor;
    }
    public function getBasicColorP_0(): dynamic {
        return $this->basicColor;
    }
    public function setY_1(int $y): void {
        $this->y = $y;
    }
    public function getY_0(): int {
        return $this->y;
    }
    public function paintSSO_4(dynamic $graphics, dynamic $string, dynamic $string2, int $offset): void {
        $this->myFontProcessor->process_1($graphics);
        $this->basicSetColorUtil->setBasicColorP_2($graphics, $this->getBasicColorP_0());
        $graphics->drawString_4($string, $this->x, $this->getY_0(), $this->hudGraphicsPosition->getAnchor_0());
        $graphics->drawString_4($string2, \JR::i32($this->x + $offset), $this->getY_0(), $this->hudGraphicsPosition->getAnchor_0());
    }
    public function paintSSOO_5(dynamic $graphics, dynamic $string, dynamic $string2, int $offset, int $offset2): void {
        $this->myFontProcessor->process_1($graphics);
        $graphics->setColor_1($this->getColor_0());
        $graphics->drawString_4($string, \JR::i32($this->x + $offset), $this->getY_0(), $this->hudGraphicsPosition->getAnchor_0());
        $graphics->drawString_4($string2, \JR::i32($this->x + $offset2), $this->getY_0(), $this->hudGraphicsPosition->getAnchor_0());
    }
    public function paintDXY_9(dynamic $graphics, dynamic $charArray, int $offset, int $len, dynamic $charArray2, int $offset2, int $len2, int $xOffset, int $xOffset2): void {
        $this->myFontProcessor->process_1($graphics);
        $this->basicSetColorUtil->setBasicColorP_2($graphics, $this->getBasicColorP_0());
        $y = $this->getY_0();
        $graphics->drawChars_6($charArray, $offset, $len, \JR::i32($this->x + $xOffset), $y, $this->hudGraphicsPosition->getAnchor_0());
        $graphics->drawChars_6($charArray2, $offset2, $len2, \JR::i32($this->x + $xOffset2), $y, $this->hudGraphicsPosition->getAnchor_0());
    }
    public function paintDX_8(dynamic $graphics, dynamic $charArray, int $offset, int $len, dynamic $charArray2, int $offset2, int $len2, int $xOffset): void {
        $this->myFontProcessor->process_1($graphics);
        $this->basicSetColorUtil->setBasicColorP_2($graphics, $this->getBasicColorP_0());
        $y = $this->getY_0();
        $graphics->drawChars_6($charArray, $offset, $len, $this->x, $y, $this->hudGraphicsPosition->getAnchor_0());
        $graphics->drawChars_6($charArray2, $offset2, $len2, \JR::i32($this->x + $xOffset), $y, $this->hudGraphicsPosition->getAnchor_0());
    }
    public function paintOffsetAndLength_4(dynamic $graphics, dynamic $charArray, int $offset, int $len): void {
        $this->myFontProcessor->process_1($graphics);
        $this->basicSetColorUtil->setBasicColorP_2($graphics, $this->getBasicColorP_0());
        $y = $this->getY_0();
        $graphics->drawChars_6($charArray, $offset, $len, $this->x, $y, $this->hudGraphicsPosition->getAnchor_0());
    }
    public function paintString_2(dynamic $graphics, dynamic $string): void {
        $this->myFontProcessor->process_1($graphics);
        $this->basicSetColorUtil->setBasicColorP_2($graphics, $this->getBasicColorP_0());
        $y = \JR::i32($this->getY_0() + $this->offsetY);
        $graphics->drawString_4($string, $this->x, $y, $this->hudGraphicsPosition->getAnchor_0());
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicHud(): void {
    \org\allbinary\game\graphics\hud\BasicHud::jclinit();
}

