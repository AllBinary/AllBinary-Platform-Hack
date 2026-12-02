// Generated Code Do Not Modify
namespace org\allbinary\game\rand;

class MyRandomFactory extends \java\lang\Object_ {
    public dynamic $mathUtil = null;
    public dynamic $rand = null;
    public static bool $jci_MyRandomFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_MyRandomFactory) {
            return;
        }
        self::$jci_MyRandomFactory = true;
        self::$instance = (new \org\allbinary\game\rand\MyRandomFactory())->jinit_MyRandomFactory_0();
    }

    public function initFields_MyRandomFactory(): this {
        $this->mathUtil = \org\allbinary\logic\math\MathUtil::getInstance_0();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_MyRandomFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_MyRandomFactory();
        $this->rand = (new \java\util\Random())->jinit_Random_1(\java\lang\System::currentTimeMillis_0());
        return $this;
    }
    public function setSeed_1(int $seed): void {
        $this->rand = (new \java\util\Random())->jinit_Random_1($seed);
    }
    public function getNextInt_1(int $range): int {
        $div = \JR::i32((\JR::idiv(\java\lang\Integer::$MAX_VALUE, $range)) + 1);
        return (\JR::idiv($this->rand->nextInt_0(), $div));
    }
    public function getAbsoluteNextInt_1(int $range): int {
        return $this->mathUtil->abs_1($this->getNextInt_1($range));
    }
    public function getAbsoluteNextIntAllowZero_1(int $range): int {
        if (($range == 0)) {
            return 0;
        } else {
            return $this->mathUtil->abs_1($this->getNextInt_1($range));
        }
    }
    public function shuffle_1(dynamic $intArray): void {
        $this->shuffleTotal_2($intArray, \JR::i32(\JR::alen($intArray) * 7));
    }
    public function shuffleTotal_2(dynamic $intArray, int $shuffleTotal): void {
        $size = \JR::alen($intArray);
        $randomIndex = 0;
        $randomIndex2 = 0;
        $value = 0;
        $index = 0;
        for (; ($index < $shuffleTotal); $index = \JR::i32($index + 1)) {
            $randomIndex = $this->getAbsoluteNextIntAllowZero_1($size);
            $randomIndex2 = $this->getAbsoluteNextIntAllowZero_1($size);
            $value = $intArray->a[$randomIndex];
            $intArray->a[$randomIndex] = $intArray->a[$randomIndex2];
            $intArray->a[$randomIndex2] = $value;
        }
    }
    public function shuffle2_2(dynamic $intArray, dynamic $intArray2): void {
        $this->shuffle2Total_3($intArray, $intArray2, \JR::i32(\JR::alen($intArray) * 7));
    }
    public function shuffle2Total_3(dynamic $intArray, dynamic $intArray2, int $shuffleTotal): void {
        $size = \JR::alen($intArray);
        $randomIndex = 0;
        $randomIndex2 = 0;
        $value = 0;
        $value2 = 0;
        $index = 0;
        for (; ($index < $shuffleTotal); $index = \JR::i32($index + 1)) {
            $randomIndex = $this->getAbsoluteNextIntAllowZero_1($size);
            $randomIndex2 = $this->getAbsoluteNextIntAllowZero_1($size);
            $value = $intArray->a[$randomIndex];
            $value2 = $intArray2->a[$randomIndex];
            $intArray->a[$randomIndex] = $intArray->a[$randomIndex2];
            $intArray->a[$randomIndex2] = $value;
            $intArray2->a[$randomIndex] = $intArray2->a[$randomIndex2];
            $intArray2->a[$randomIndex2] = $value2;
        }
    }
    public static function main_1(dynamic $args): void {
        $randomFactory = \org\allbinary\game\rand\MyRandomFactory::getInstance_0();
        $stringBuilder = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $commonSeps = \org\allbinary\string\CommonSeps::getInstance_0();
        $size2 = 100;
        $index = 0;
        for (; ($index < $size2); $index = \JR::i32($index + 1)) {
            $stringBuilder->appendint_1($randomFactory->getAbsoluteNextInt_1(3))->append_1($commonSeps->COMMA);
        }
        \java\lang\System::$out->println_1($stringBuilder->toString_0());
        $stringBuilder->delete_2(0, $stringBuilder->length_0());
        $intArray = \JR::newArray(52, 0);
        $intArray2 = \JR::newArray(52, 0);
        $size = \JR::alen($intArray);
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $intArray->a[$index] = $index;
            $intArray2->a[$index] = $index;
        }
        $randomFactory->shuffle2_2($intArray, $intArray2);
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $stringBuilder->appendint_1($intArray->a[$index])->append_1($commonSeps->COMMA);
        }
        \java\lang\System::$out->println_1($stringBuilder->toString_0());
        $stringBuilder->delete_2(0, $stringBuilder->length_0());
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $stringBuilder->appendint_1($intArray2->a[$index])->append_1($commonSeps->COMMA);
        }
        \java\lang\System::$out->println_1($stringBuilder->toString_0());
        $found = false;
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $found = false;
            $index2 = 0;
            for (; ($index2 < $size); $index2 = \JR::i32($index2 + 1)) {
                if (($intArray->a[$index2] == $index)) {
                    $found = true;
                }
            }
            if ((!$found)) {
                throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_MyRandomFactory(): void {
    \org\allbinary\game\rand\MyRandomFactory::jclinit();
}

