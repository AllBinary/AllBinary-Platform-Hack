// Generated Code Do Not Modify
namespace org\allbinary\game\displayable\canvas;

class CheatGameInputProcessor extends \org\allbinary\game\input\PlayerGameInput {
    public dynamic $PROCESS_GAME = null;
    public dynamic $gameCanvas = null;
    public dynamic $gameKeyFactory = null;
    public static bool $jci_CheatGameInputProcessor = false;
    public static dynamic $inputProcessor = null;

    public static function jclinit(): void {
        if (self::$jci_CheatGameInputProcessor) {
            return;
        }
        self::$jci_CheatGameInputProcessor = true;
        self::$inputProcessor = \org\allbinary\game\layer\special\SpecialGameInputFactory::$NO_SPECIAL_GAME_INPUT;
    }

    public function initFields_CheatGameInputProcessor(): this {
        $this->PROCESS_GAME = 'processGame';
        $this->gameKeyFactory = \org\allbinary\game\input\GameKeyFactory::getInstance_0();
        return $this;
    }
    public function jinit_CheatGameInputProcessor_1(dynamic $gameCanvas): this {
        $this->jinit_PlayerGameInput_3((new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0(), (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0(), -1);
        $this->initFields_CheatGameInputProcessor();
        $this->gameCanvas = $gameCanvas;
        return $this;
    }
    public function update_0(): void {
        try {
            $gameLayerManager = $this->gameCanvas->getLayerManager_0();
            $list = $this->getGameKeyEventList_0();
            $size = $list->size_0();
            $index = 0;
            for (; ($index < $size); $index = \JR::i32($index + 1)) {
                $anyType = $list->objectArray->a[$index];
                $key = \org\allbinary\game\input\event\GameKeyEventUtil::getKey_1($anyType);
                if (($key == $this->gameKeyFactory->LEVEL_DOWN->getId_0())) {
                    self::$inputProcessor->strafeLeft_0();
                    break;
                } else if (($key == $this->gameKeyFactory->LEVEL_UP->getId_0())) {
                    self::$inputProcessor->strafeRight_0();
                    break;
                }
                if (($key == $this->gameKeyFactory->LEFT->getId_0())) {
                    self::$inputProcessor->left_0();
                    break;
                } else if (($key == $this->gameKeyFactory->RIGHT->getId_0())) {
                    self::$inputProcessor->right_0();
                    break;
                } else if (($key == $this->gameKeyFactory->UP->getId_0())) {
                    self::$inputProcessor->up_0();
                    break;
                } else if (($key == $this->gameKeyFactory->DOWN->getId_0())) {
                    self::$inputProcessor->down_0();
                    break;
                } else if (($key == $this->gameKeyFactory->KEY_NUM1->getId_0())) {
                    self::$inputProcessor->special1_2($gameLayerManager, \org\allbinary\game\input\event\GameKeyEvent::$NONE);
                    break;
                } else if (($key == $this->gameKeyFactory->KEY_NUM3->getId_0())) {
                    self::$inputProcessor->special2_2($gameLayerManager, \org\allbinary\game\input\event\GameKeyEvent::$NONE);
                    break;
                }
            }
            $list->clear_0();
        } catch (\Throwable $jxN82988) {
            $jcN82988 = \JR::caught($jxN82988);
            if (($jcN82988 is \java\lang\Exception)) {
                $e = $jcN82988;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->UPDATE, $e);
            } else {
                throw $jxN82988;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_CheatGameInputProcessor(): void {
    \org\allbinary\game\displayable\canvas\CheatGameInputProcessor::jclinit();
}

