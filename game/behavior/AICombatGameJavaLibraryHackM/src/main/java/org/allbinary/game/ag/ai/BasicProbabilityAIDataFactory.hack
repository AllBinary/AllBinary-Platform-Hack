// Generated Code Do Not Modify
namespace org\allbinary\game\ag\ai;

class BasicProbabilityAIDataFactory extends \java\lang\Object_ {
    public static bool $jci_BasicProbabilityAIDataFactory = false;

    public static function jclinit(): void {
        if (self::$jci_BasicProbabilityAIDataFactory) {
            return;
        }
        self::$jci_BasicProbabilityAIDataFactory = true;
    }

    public function initFields_BasicProbabilityAIDataFactory(): this {
        return $this;
    }

    public function jinit_BasicProbabilityAIDataFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_BasicProbabilityAIDataFactory();
        return $this;
    }
    public function getInstance_0(): dynamic {
        $likelyhoodIntegerArray = \JR::newArray2(\JR::i32(\javax\microedition\lcdui\Canvas::$KEY_NUM9 + 1), 2, null);
        $smallIntegerSingletonFactory = \org\allbinary\logic\math\SmallIntegerSingletonFactory::getInstance_0();
        $likelyhoodIntegerArray->a[\javax\microedition\lcdui\Canvas::$UP]->a[0] = $smallIntegerSingletonFactory->getAt_1(0);
        $likelyhoodIntegerArray->a[\javax\microedition\lcdui\Canvas::$UP]->a[1] = $smallIntegerSingletonFactory->getAt_1(10);
        $likelyhoodIntegerArray->a[\javax\microedition\lcdui\Canvas::$DOWN]->a[0] = $smallIntegerSingletonFactory->getAt_1(10);
        $likelyhoodIntegerArray->a[\javax\microedition\lcdui\Canvas::$DOWN]->a[1] = $smallIntegerSingletonFactory->getAt_1(14);
        $likelyhoodIntegerArray->a[\javax\microedition\lcdui\Canvas::$LEFT]->a[0] = $smallIntegerSingletonFactory->getAt_1(14);
        $likelyhoodIntegerArray->a[\javax\microedition\lcdui\Canvas::$LEFT]->a[1] = $smallIntegerSingletonFactory->getAt_1(18);
        $likelyhoodIntegerArray->a[\javax\microedition\lcdui\Canvas::$RIGHT]->a[0] = $smallIntegerSingletonFactory->getAt_1(18);
        $likelyhoodIntegerArray->a[\javax\microedition\lcdui\Canvas::$RIGHT]->a[1] = $smallIntegerSingletonFactory->getAt_1(22);
        $likelyhoodIntegerArray->a[\javax\microedition\lcdui\Canvas::$KEY_NUM7]->a[0] = $smallIntegerSingletonFactory->getAt_1(22);
        $likelyhoodIntegerArray->a[\javax\microedition\lcdui\Canvas::$KEY_NUM7]->a[1] = $smallIntegerSingletonFactory->getAt_1(26);
        $likelyhoodIntegerArray->a[\javax\microedition\lcdui\Canvas::$KEY_NUM9]->a[0] = $smallIntegerSingletonFactory->getAt_1(26);
        $likelyhoodIntegerArray->a[\javax\microedition\lcdui\Canvas::$KEY_NUM9]->a[1] = $smallIntegerSingletonFactory->getAt_1(30);
        $likelyhoodIntegerArray->a[\javax\microedition\lcdui\Canvas::$KEY_NUM1]->a[0] = $smallIntegerSingletonFactory->getAt_1(30);
        $likelyhoodIntegerArray->a[\javax\microedition\lcdui\Canvas::$KEY_NUM1]->a[1] = $smallIntegerSingletonFactory->getAt_1(40);
        $repeatLikelyhoodIntegerArray = \JR::newArray(\JR::i32(\javax\microedition\lcdui\Canvas::$KEY_NUM9 + 1), null);
        $repeatLikelyhoodIntegerArray->a[\javax\microedition\lcdui\Canvas::$UP] = $smallIntegerSingletonFactory->getAt_1(0);
        $repeatLikelyhoodIntegerArray->a[\javax\microedition\lcdui\Canvas::$DOWN] = $smallIntegerSingletonFactory->getAt_1(0);
        $repeatLikelyhoodIntegerArray->a[\javax\microedition\lcdui\Canvas::$LEFT] = $smallIntegerSingletonFactory->getAt_1(0);
        $repeatLikelyhoodIntegerArray->a[\javax\microedition\lcdui\Canvas::$RIGHT] = $smallIntegerSingletonFactory->getAt_1(0);
        $repeatLikelyhoodIntegerArray->a[\javax\microedition\lcdui\Canvas::$KEY_NUM7] = $smallIntegerSingletonFactory->getAt_1(0);
        $repeatLikelyhoodIntegerArray->a[\javax\microedition\lcdui\Canvas::$KEY_NUM9] = $smallIntegerSingletonFactory->getAt_1(0);
        $repeatLikelyhoodIntegerArray->a[\javax\microedition\lcdui\Canvas::$KEY_NUM1] = $smallIntegerSingletonFactory->getAt_1(10);
        $inputProbability = (new \org\allbinary\game\ag\ai\InputProbability())->jinit_InputProbability_4($likelyhoodIntegerArray, $repeatLikelyhoodIntegerArray, 42, \org\allbinary\time\NoTimeDelayHelper::$SINGLETON);
        return $inputProbability->toHashtable_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicProbabilityAIDataFactory(): void {
    \org\allbinary\game\ag\ai\BasicProbabilityAIDataFactory::jclinit();
}

