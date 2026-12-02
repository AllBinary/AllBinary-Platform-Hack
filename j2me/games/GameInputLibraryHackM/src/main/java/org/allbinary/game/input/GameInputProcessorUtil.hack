// Generated Code Do Not Modify
namespace org\allbinary\game\input;

class GameInputProcessorUtil extends \java\lang\Object_ {
    public static bool $jci_GameInputProcessorUtil = false;

    public static function jclinit(): void {
        if (self::$jci_GameInputProcessorUtil) {
            return;
        }
        self::$jci_GameInputProcessorUtil = true;
    }

    public function initFields_GameInputProcessorUtil(): this {
        return $this;
    }

    public function jinit_GameInputProcessorUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_GameInputProcessorUtil();
        return $this;
    }
    public static function init_1(dynamic $inputProcessorArray): void {
        $noInputProcessor = \org\allbinary\game\input\GameInputProcessor::getInstance_0();
        $total = \org\allbinary\game\input\InputFactory::getInstance_0()->MAX;
        $index = 0;
        for (; ($index < $total); $index = \JR::i32($index + 1)) {
            $inputProcessorCanBeNull = $inputProcessorArray->a[$index];
            if (($inputProcessorCanBeNull === null)) {
                $inputProcessorArray->a[$index] = $noInputProcessor;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_GameInputProcessorUtil(): void {
    \org\allbinary\game\input\GameInputProcessorUtil::jclinit();
}

