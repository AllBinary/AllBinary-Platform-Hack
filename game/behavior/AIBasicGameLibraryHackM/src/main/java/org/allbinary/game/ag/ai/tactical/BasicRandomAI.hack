// Generated Code Do Not Modify
namespace org\allbinary\game\ag\ai\tactical;

class BasicRandomAI extends \org\allbinary\game\ai\BasicAI {
    public int $i_random = 0;
    public dynamic $inputProbability = null;
    public dynamic $visitor = null;
    public dynamic $keyArray = null;
    public dynamic $myRandomFactory = null;
    public static bool $jci_BasicRandomAI = false;

    public static function jclinit(): void {
        if (self::$jci_BasicRandomAI) {
            return;
        }
        self::$jci_BasicRandomAI = true;
    }

    public function initFields_BasicRandomAI(): this {
        $this->i_random = 0;
        $this->keyArray = \JR::arr(vec[\javax\microedition\lcdui\Canvas::$UP, \javax\microedition\lcdui\Canvas::$DOWN, \javax\microedition\lcdui\Canvas::$LEFT, \javax\microedition\lcdui\Canvas::$RIGHT, \javax\microedition\lcdui\Canvas::$KEY_NUM1, \javax\microedition\lcdui\Canvas::$KEY_NUM7, \javax\microedition\lcdui\Canvas::$KEY_NUM9]);
        $this->myRandomFactory = \org\allbinary\game\rand\MyRandomFactory::getInstance_0();
        return $this;
    }
    public function jinit_BasicRandomAI_4(dynamic $ownerLayerInterface, dynamic $gameInput, dynamic $inputProbability, dynamic $visitor): this {
        $this->jinit_BasicAI_2($ownerLayerInterface, $gameInput);
        $this->initFields_BasicRandomAI();
        $this->inputProbability = $inputProbability;
        $this->visitor = $visitor;
        return $this;
    }
    public function processAI_1(dynamic $allBinaryLayerManager): void {
        if ($this->inputProbability->getTimeDelayHelper_0()->isTime_1(\org\allbinary\time\GameTickTimeDelayHelperFactory::getInstance_0()->startTime)) {
            $this->i_random = $this->myRandomFactory->getAbsoluteNextInt_1($this->inputProbability->getMax_0());
            $repeat = false;
            $repeatLikelyhoodIntegerArray = $this->inputProbability->getRepeatLikelyhoodIntegerArray_0();
            if ((($this->getLastKey_0() != -1) && (\JV::intValue_0($repeatLikelyhoodIntegerArray->a[$this->getLastKey_0()]) >= $this->i_random))) {
                $repeat = true;
            }
            if ((!$repeat)) {
                $likelyhoodIntegerArray = $this->inputProbability->getLikelyhoodIntegerArray_0();
                $this->i_random = $this->myRandomFactory->getAbsoluteNextInt_1($this->inputProbability->getMax_0());
                $size = \JR::alen($this->keyArray);
                $likelyhoodIntegerKeyArray = \JR::nul();
                $index = 0;
                for (; ($index < $size); $index = \JR::i32($index + 1)) {
                    $key = $this->keyArray->a[$index];
                    $likelyhoodIntegerKeyArray = $likelyhoodIntegerArray->a[$key];
                    if (((\JR::alen($likelyhoodIntegerArray) >= $key) && ($likelyhoodIntegerKeyArray->a[0] !== null))) {
                        if ((($this->i_random >= \JV::intValue_0($likelyhoodIntegerKeyArray->a[0])) && ($this->i_random < \JV::intValue_0($likelyhoodIntegerKeyArray->a[1])))) {
                            $this->setLastKey_1($key);
                            break;
                        }
                    }
                }
            }
            $this->visitor->visit_1($this);
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicRandomAI(): void {
    \org\allbinary\game\ag\ai\tactical\BasicRandomAI::jclinit();
}

