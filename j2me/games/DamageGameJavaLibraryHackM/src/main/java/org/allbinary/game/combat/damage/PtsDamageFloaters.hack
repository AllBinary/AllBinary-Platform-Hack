// Generated Code Do Not Modify
namespace org\allbinary\game\combat\damage;

class PtsDamageFloaters extends \org\allbinary\game\combat\damage\DamageFloaters {
    public dynamic $basicSetColorUtil = null;
    public dynamic $layerInterface = null;
    public dynamic $lastDamage = null;
    public dynamic $lastDamageString = null;
    public dynamic $lastDamageStringSizeArray = null;
    public dynamic $circularIndexUtil = null;
    public dynamic $primitiveLongUtil = null;
    public dynamic $myRandomFactory = null;
    public static bool $jci_PtsDamageFloaters = false;
    public static dynamic $basicColorArrayIndexer = null;

    public static function jclinit(): void {
        if (self::$jci_PtsDamageFloaters) {
            return;
        }
        self::$jci_PtsDamageFloaters = true;
        self::$basicColorArrayIndexer = (new \org\allbinary\graphics\color\BasicColorArrayIndexer())->jinit_BasicColorArrayIndexer_1(\JR::arr(vec[\org\allbinary\graphics\color\BasicColorFactory::getInstance_0()->WHITE, \org\allbinary\graphics\color\BasicColorFactory::getInstance_0()->RED, \org\allbinary\graphics\color\BasicColorFactory::getInstance_0()->YELLOW, \org\allbinary\graphics\color\BasicColorFactory::getInstance_0()->BLUE]));
    }

    public function initFields_PtsDamageFloaters(): this {
        $this->basicSetColorUtil = \org\allbinary\graphics\color\BasicColorSetUtil::getInstance_0();
        $this->lastDamage = \JR::newArray(5, 0);
        $this->lastDamageString = \JR::newArray2(5, 0, 0);
        $this->lastDamageStringSizeArray = \JR::newArray(5, 0);
        $this->circularIndexUtil = \org\allbinary\util\CircularIndexUtil::createInstance_1(5);
        $this->myRandomFactory = \org\allbinary\game\rand\MyRandomFactory::getInstance_0();
        return $this;
    }
    public function jinit_PtsDamageFloaters_1(dynamic $layerInterface): this {
        $this->jinit_DamageFloaters_0();
        $this->initFields_PtsDamageFloaters();
        $this->primitiveLongUtil = \org\allbinary\logic\math\PrimitiveLongUtil::createPowerOfTen_1(100000);
        $this->layerInterface = $layerInterface;
        $CHAR_ARRAY = \org\allbinary\logic\java\character\CharArrayFactory::getInstance_0()->getZeroCharArray_0();
        $index = \JR::i32(\JR::alen($this->lastDamageString) - 1);
        for (; ($index >= 0); $index = \JR::i32($index - 1)) {
            $this->lastDamageString->a[$index] = $CHAR_ARRAY;
        }
        return $this;
    }
    public function add_1(int $damage): void {
        $index = $this->circularIndexUtil->getIndex_0();
        $this->lastDamage->a[$index] = $damage;
        $this->lastDamageString->a[$index] = $this->primitiveLongUtil->getCharArray_1($this->lastDamage->a[$index]);
        $this->lastDamageStringSizeArray->a[$index] = $this->primitiveLongUtil->getCurrentTotalDigits_0();
        $this->circularIndexUtil->next_0();
    }
    public function paint_1(dynamic $graphics): void {
        $viewPosition = $this->layerInterface->getViewPosition_0();
        $x = $viewPosition->getX_0();
        $y = $viewPosition->getY_0();
        $index = \JR::i32(\JR::alen($this->lastDamage) - 1);
        for (; ($index >= 0); $index = \JR::i32($index - 1)) {
            if (($this->lastDamage->a[$index] != 0)) {
                $delta = \JR::i32(10 * (\JR::i32($index + 2)));
                $this->basicSetColorUtil->setBasicColorP_2($graphics, self::$basicColorArrayIndexer->get_0());
                $graphics->drawChars_6($this->lastDamageString->a[$index], 0, $this->lastDamageStringSizeArray->a[$index], \JR::i32($x - $this->myRandomFactory->getNextInt_1($delta)), \JR::i32($y - $delta), 0);
                self::$basicColorArrayIndexer->next_0();
            }
            $this->lastDamage->a[$index] = 0;
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_PtsDamageFloaters(): void {
    \org\allbinary\game\combat\damage\PtsDamageFloaters::jclinit();
}

