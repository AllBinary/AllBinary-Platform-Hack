// Generated Code Do Not Modify
namespace org\allbinary\graphics\pipeline;

class RandomTranslation extends \java\lang\Object_ {
    public static bool $jci_RandomTranslation = false;

    public static function jclinit(): void {
        if (self::$jci_RandomTranslation) {
            return;
        }
        self::$jci_RandomTranslation = true;
    }

    public function initFields_RandomTranslation(): this {
        return $this;
    }

    public function jinit_RandomTranslation_0(): this {
        $this->jinit_Object_0();
        $this->initFields_RandomTranslation();
        return $this;
    }
    public static function getInstance_2(dynamic $vector, int $howMuch): dynamic {
        $myRandomFactory = \org\allbinary\game\rand\MyRandomFactory::getInstance_0();
        $x = \JR::i32(-$myRandomFactory->getNextInt_1($howMuch));
        $y = $myRandomFactory->getNextInt_1($howMuch);
        $graphicsPipe = (new \org\allbinary\graphics\pipeline\BasicGraphicsPipeline())->jinit_BasicGraphicsPipeline_1($vector);
        $graphicsPipe->createMatrix_0();
        $graphicsPipe->translate_2($x, $y);
        return $graphicsPipe->getMatrix_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_RandomTranslation(): void {
    \org\allbinary\graphics\pipeline\RandomTranslation::jclinit();
}

