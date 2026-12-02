// Generated Code Do Not Modify
namespace org\allbinary\game\displayable\canvas;

class DemoCanvasBasicStartInputProcessor extends \org\allbinary\game\displayable\canvas\BasicMenuInputProcessor {
    public static bool $jci_DemoCanvasBasicStartInputProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_DemoCanvasBasicStartInputProcessor) {
            return;
        }
        self::$jci_DemoCanvasBasicStartInputProcessor = true;
    }

    public function initFields_DemoCanvasBasicStartInputProcessor(): this {
        return $this;
    }
    public function jinit_DemoCanvasBasicStartInputProcessor_2(dynamic $gameKeyEventList, dynamic $gameCanvas): this {
        $this->jinit_BasicMenuInputProcessor_3($gameKeyEventList, -1, $gameCanvas);
        $this->initFields_DemoCanvasBasicStartInputProcessor();
        return $this;
    }
    public function processInputList_0(): int {
        $list = $this->getGameKeyEventList_0();
        $size = $list->size_0();
        $gameKeyEvent = \JR::nul();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $gameKeyEvent = $list->objectArray->a[$index];
            $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1('Start GameKey: ')->append_1(\org\allbinary\logic\string\StringUtil::getInstance_0()->toString_1($gameKeyEvent))->toString_0(), $this, \org\allbinary\game\input\GameInputStrings::getInstance_0()->PROCESS_INPUT);
        }
        $this->getCanvas_0()->getCustomCommandListener_0()->commandAction_2(\org\allbinary\game\commands\GameCommandsFactory::getInstance_0()->START_COMMAND, \javax\microedition\lcdui\NullCanvas::$NULL_CANVAS);
        return $size;
    }
}

<<__DynamicallyCallable>>
function jclinit_DemoCanvasBasicStartInputProcessor(): void {
    \org\allbinary\game\displayable\canvas\DemoCanvasBasicStartInputProcessor::jclinit();
}

