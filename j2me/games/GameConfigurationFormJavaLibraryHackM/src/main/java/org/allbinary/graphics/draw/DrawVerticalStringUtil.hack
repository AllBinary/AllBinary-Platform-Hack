// Generated Code Do Not Modify
namespace org\allbinary\graphics\draw;

class DrawVerticalStringUtil extends \java\lang\Object_ {
    public dynamic $EMPTY_STRING = null;
    public int $anchor = 0;
    public int $charHeight = 0;
    public int $offsetY = 0;
    public dynamic $offsetXArray = null;
    public static bool $jci_DrawVerticalStringUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_DrawVerticalStringUtil) {
            return;
        }
        self::$jci_DrawVerticalStringUtil = true;
        self::$instance = (new \org\allbinary\graphics\draw\DrawVerticalStringUtil())->jinit_DrawVerticalStringUtil_0();
    }

    public function initFields_DrawVerticalStringUtil(): this {
        $this->EMPTY_STRING = \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
        $this->anchor = \org\allbinary\graphics\Anchor::$TOP_LEFT;
        $this->offsetXArray = \org\allbinary\logic\NullUtil::getInstance_0()->NULL_INT_ARRAY;
        return $this;
    }

    public function jinit_DrawVerticalStringUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_DrawVerticalStringUtil();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function updateMeasurement_2(dynamic $graphics, dynamic $string): void {
        $openGLFeatureUtil = \org\allbinary\graphics\opengles\OpenGLFeatureUtil::getInstance_0();
        $font = $graphics->getFont_0();
        $this->charHeight = $font->getHeight_0();
        $this->offsetY = 0;
        if (\org\allbinary\J2MEUtil::isHTML_0()) {
            $this->charHeight = \JR::i32($this->charHeight + 1);
        } else if ($openGLFeatureUtil->isAnyThreed_0()) {
            $this->charHeight = \JR::i32($this->charHeight + 2);
            if (\org\allbinary\AndroidUtil::isAndroid_0()) {
            } else {
                $this->offsetY = \JR::i32(2 + (\JR::idiv(\JR::i32($this->charHeight * 2), 3)));
            }
        }
        $size = \JS::length_0($string);
        $aChar = 0;
        $offsetXArray = \JR::newArray($size, 0);
        $index = \JR::i32($size - 1);
        for (; ($index >= 0); $index = \JR::i32($index - 1)) {
            $aChar = \JS::charAt_1($string, $index);
            if ($openGLFeatureUtil->isAnyThreed_0()) {
                $offsetXArray->a[$index] = \JR::idiv($font->charWidth_1($aChar), 2);
            }
        }
        $this->offsetXArray = $offsetXArray;
    }
    public function paintVerticle_5(dynamic $graphics, dynamic $string, int $x, int $y, int $anchor): void {
        $size = \JS::length_0($string);
        $aChar = 0;
        $index = \JR::i32($size - 1);
        for (; ($index >= 0); $index = \JR::i32($index - 1)) {
            $aChar = \JS::charAt_1($string, $index);
            $graphics->drawChar_4($aChar, \JR::i32($x + $this->offsetXArray->a[$index]), \JR::i32(\JR::i32($y + (\JR::i32($this->charHeight * $index))) + $this->offsetY), $anchor);
        }
    }
    public function drawCenterString_6(dynamic $graphics, dynamic $string, int $offset, int $length, int $x, int $y): void {
        $width = (\JR::shr($graphics->getFont_0()->substringWidth_3($string, $offset, $length), 1));
        try {
            $graphics->drawSubstring_6($string, $offset, $length, \JR::i32($x - $width), $y, $this->anchor);
        } catch (\Throwable $jxN70068) {
            $jcN70068 = \JR::caught($jxN70068);
            if (($jcN70068 is \java\lang\Exception)) {
                $e = $jcN70068;
            \org\allbinary\logic\communication\log\PreLogUtil::put_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1('Exception: stringLength: ')->appendint_1(\JS::length_0($string))->append_1(' offset: ')->appendint_1($offset)->append_1(' currentLength: ')->appendint_1($length)->toString_0(), $this, 'drawCenterString');
            } else {
                throw $jxN70068;
            }
        }
    }
    public function drawCenterStrings_5(dynamic $graphics, dynamic $stringArray, int $maxWidth, int $x, int $y): void {
        $extraLines = 0;
        $index = 0;
        for (; ($index < \JR::alen($stringArray)); $index = \JR::i32($index + 1)) {
            $string = $stringArray->a[$index];
            if (($string !== $this->EMPTY_STRING)) {
                $width = $graphics->getFont_0()->stringWidth_1($string);
                $minTotalLines = 1;
                if (($width > $maxWidth)) {
                    $minTotalLines = \JR::i32((\JR::idiv($width, $maxWidth)) + 1);
                }
                $linePortion = \JR::idiv(\JS::length_0($string), $minTotalLines);
                $offset = 0;
                $currentLength = $linePortion;
                $size = \JS::length_0($string);
                while (($offset < $size)) {
                    if ((\JR::i32($offset + $currentLength) > $size)) {
                        $currentLength = \JR::i32($size - $offset);
                    }
                    if ((\JR::i32($offset + $currentLength) != $size)) {
                        while ((($currentLength > 0) && (\JS::charAt_1($stringArray->a[$index], \JR::i32($offset + $currentLength)) != 32))) {
                            $currentLength = \JR::i32($currentLength - 1);
                        }
                        if (($currentLength <= 4)) {
                            $currentLength = $linePortion;
                        }
                    }
                    $this->drawCenterString_6($graphics, $string, $offset, $currentLength, $x, \JR::i32($y + (\JR::i32((\JR::i32($index + \JR::postIncI(inout $extraLines, +1, 'INT'))) * $this->charHeight))));
                    $offset = \JR::i32($offset + $currentLength);
                    $currentLength = $linePortion;
                }
                $extraLines = \JR::i32($extraLines - 1);
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_DrawVerticalStringUtil(): void {
    \org\allbinary\graphics\draw\DrawVerticalStringUtil::jclinit();
}

