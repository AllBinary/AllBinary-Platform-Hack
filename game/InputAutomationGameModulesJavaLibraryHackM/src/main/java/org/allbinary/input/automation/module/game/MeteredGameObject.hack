// Generated Code Do Not Modify
namespace org\allbinary\input\automation\module\game;

class MeteredGameObject extends \java\lang\Object_ implements \org\allbinary\input\automation\module\game\MeteredGameObjectInterface {
    public dynamic $ratios = null;
    public bool $good = false;
    public bool $dropping = false;
    public dynamic $minX = null;
    public dynamic $maxX = null;
    public dynamic $y = null;
    public dynamic $size = null;
    public dynamic $RATIOS_LABEL = null;
    public dynamic $IS_GOOD_LABEL = null;
    public dynamic $IS_DROPPPING_LABEL = null;
    public static bool $jci_MeteredGameObject = false;

    public static function jclinit(): void {
        if (self::$jci_MeteredGameObject) {
            return;
        }
        self::$jci_MeteredGameObject = true;
    }

    public function initFields_MeteredGameObject(): this {
        $this->good = false;
        $this->dropping = false;
        $this->RATIOS_LABEL = 'Ratios: ';
        $this->IS_GOOD_LABEL = 'isGood: ';
        $this->IS_DROPPPING_LABEL = 'isDropping: ';
        return $this;
    }
    public function jinit_MeteredGameObject_4(dynamic $bufferedImage, dynamic $minX, dynamic $maxX, dynamic $y): this {
        $this->jinit_Object_0();
        $this->initFields_MeteredGameObject();
        $this->setRatios_1(\JR::newArray(\JR::alen($bufferedImage), null));
        $this->setMinX_1($minX);
        $this->setMaxX_1($maxX);
        $this->setY_1($y);
        $this->setSize_1(\JR::arith('MINUS', $maxX, $minX));
        $index = 0;
        for (; ($index < \JR::alen($bufferedImage)); $index = \JR::i32($index + 1)) {
            $nominator = \org\allbinary\input\automation\module\game\GraphicsAnalysisUtil::getNominator_4($bufferedImage->a[$index], $this->getMinX_0(), $this->getMaxX_0(), $this->getY_0());
            $this->getRatios_0()->a[$index] = \JR::box('Double', \JR::ddiv($nominator, $this->getSize_0()));
        }
        if ((\JV::doubleValue_0($this->getRatios_0()->a[\JR::i32(\JR::alen($bufferedImage) - 1)]) > ((float) (\JR::f32(0.93))))) {
            $this->setGood_1(true);
        } else {
            $this->setGood_1(false);
        }
        if ((\JV::doubleValue_0($this->getRatios_0()->a[\JR::i32(\JR::alen($bufferedImage) - 1)]) < \JV::doubleValue_0($this->getRatios_0()->a[0]))) {
            $this->setDropping_1(true);
        } else {
            $this->setDropping_1(false);
        }
        return $this;
    }
    public function isGood_0(): bool {
        return $this->good;
    }
    public function setGood_1(bool $good): void {
        $this->good = $good;
    }
    public function isDropping_0(): bool {
        return $this->dropping;
    }
    public function setDropping_1(bool $dropping): void {
        $this->dropping = $dropping;
    }
    public function getRatios_0(): dynamic {
        return $this->ratios;
    }
    public function toString_0(): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $commonSeps = \org\allbinary\string\CommonSeps::getInstance_0();
        $stringBuffer->append_1($commonSeps->NEW_LINE);
        $stringBuffer->append_1($this->RATIOS_LABEL);
        $index = 0;
        for (; ($index < \JR::alen($this->getRatios_0())); $index = \JR::i32($index + 1)) {
            $stringBuffer->append_1(\JV::toString_0($this->getRatios_0()->a[$index]));
            if (($index < \JR::i32(\JR::alen($this->getRatios_0()) - 1))) {
                $stringBuffer->append_1($commonSeps->COMMA_SEP);
            }
        }
        $stringBuffer->append_1($commonSeps->NEW_LINE);
        $stringBuffer->append_1($this->IS_GOOD_LABEL);
        $stringBuffer->appendboolean_1($this->isGood_0());
        $stringBuffer->append_1($commonSeps->NEW_LINE);
        $stringBuffer->append_1($this->IS_DROPPPING_LABEL);
        $stringBuffer->appendboolean_1($this->isDropping_0());
        return $stringBuffer->toString_0();
    }
    public function setRatios_1(dynamic $ratios): void {
        $this->ratios = $ratios;
    }
    public function getMinX_0(): dynamic {
        return $this->minX;
    }
    public function setMinX_1(dynamic $minX): void {
        $this->minX = $minX;
    }
    public function getMaxX_0(): dynamic {
        return $this->maxX;
    }
    public function setMaxX_1(dynamic $maxX): void {
        $this->maxX = $maxX;
    }
    public function getY_0(): dynamic {
        return $this->y;
    }
    public function setY_1(dynamic $y): void {
        $this->y = $y;
    }
    public function getSize_0(): dynamic {
        return $this->size;
    }
    public function setSize_1(dynamic $size): void {
        $this->size = $size;
    }
}

<<__DynamicallyCallable>>
function jclinit_MeteredGameObject(): void {
    \org\allbinary\input\automation\module\game\MeteredGameObject::jclinit();
}

