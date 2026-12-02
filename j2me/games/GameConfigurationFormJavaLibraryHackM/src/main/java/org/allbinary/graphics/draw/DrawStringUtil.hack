// Generated Code Do Not Modify
namespace org\allbinary\graphics\draw;

class DrawStringUtil extends \java\lang\Object_ {
    public dynamic $EMPTY_STRING = null;
    public int $anchor = 0;
    public static bool $jci_DrawStringUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_DrawStringUtil) {
            return;
        }
        self::$jci_DrawStringUtil = true;
        self::$instance = (new \org\allbinary\graphics\draw\DrawStringUtil())->jinit_DrawStringUtil_0();
    }

    public function initFields_DrawStringUtil(): this {
        $this->EMPTY_STRING = \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
        $this->anchor = \org\allbinary\graphics\Anchor::$TOP_LEFT;
        return $this;
    }

    public function jinit_DrawStringUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_DrawStringUtil();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function drawCenterString_6(dynamic $graphics, dynamic $string, int $offset, int $length, int $x, int $y): void {
        $width = (\JR::shr($graphics->getFont_0()->substringWidth_3($string, $offset, $length), 1));
        try {
            $graphics->drawSubstring_6($string, $offset, $length, \JR::i32($x - $width), $y, $this->anchor);
        } catch (\Throwable $jxN68671) {
            $jcN68671 = \JR::caught($jxN68671);
            if (($jcN68671 is \java\lang\Exception)) {
                $e = $jcN68671;
            \org\allbinary\logic\communication\log\PreLogUtil::put_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1('Exception: stringLength: ')->appendint_1(\JS::length_0($string))->append_1(' offset: ')->appendint_1($offset)->append_1(' currentLength: ')->appendint_1($length)->toString_0(), $this, 'drawCenterString');
            } else {
                throw $jxN68671;
            }
        }
    }
    public function drawCenterStrings_6(dynamic $graphics, dynamic $stringArray, int $maxWidth, int $charHeight, int $x, int $y): void {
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
                    $this->drawCenterString_6($graphics, $string, $offset, $currentLength, $x, \JR::i32($y + (\JR::i32((\JR::i32($index + \JR::postIncI(inout $extraLines, +1, 'INT'))) * $charHeight))));
                    $offset = \JR::i32($offset + $currentLength);
                    $currentLength = $linePortion;
                }
                $extraLines = \JR::i32($extraLines - 1);
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_DrawStringUtil(): void {
    \org\allbinary\graphics\draw\DrawStringUtil::jclinit();
}

