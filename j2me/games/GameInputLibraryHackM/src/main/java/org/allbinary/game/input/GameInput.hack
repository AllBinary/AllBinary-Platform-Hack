// Generated Code Do Not Modify
namespace org\allbinary\game\input;

class GameInput extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $gameKeyEventList = null;
    public dynamic $removalGameKeyEventList = null;
    public bool $isRemoveDuplicateKeyPresses = false;
    public static bool $jci_GameInput = false;

    public static function jclinit(): void {
        if (self::$jci_GameInput) {
            return;
        }
        self::$jci_GameInput = true;
    }

    public function initFields_GameInput(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        return $this;
    }
    public function jinit_GameInput_2(dynamic $gameKeyEventList, dynamic $removalGameKeyEventList): this {
        $this->jinit_Object_0();
        $this->initFields_GameInput();
        $this->gameKeyEventList = $gameKeyEventList;
        $this->removalGameKeyEventList = $removalGameKeyEventList;
        $this->isRemoveDuplicateKeyPresses = \org\allbinary\game\configuration\feature\Features::getInstance_0()->isFeature_1(\org\allbinary\game\configuration\feature\InputFeatureFactory::getInstance_0()->REMOVE_DUPLICATE_KEY_PRESSES);
        return $this;
    }
    public function add_1(dynamic $gameKeyEvent): void {
        if (($this->isRemoveDuplicateKeyPresses && $this->gameKeyEventList->contains_1($gameKeyEvent))) {
            return;
        }
        if (($gameKeyEvent !== null)) {
            $this->gameKeyEventList->add_1($gameKeyEvent);
        } else {
            $this->logUtil->putF_3('Danger Passed Null GameKeyEvent', $this, $this->commonStrings->ADD);
        }
    }
    public function addForRemoval_1(dynamic $gameKeyEvent): void {
        $this->removalGameKeyEventList->add_1($gameKeyEvent);
    }
    public function isForRemoval_1(dynamic $gameKeyEvent): bool {
        return $this->removalGameKeyEventList->contains_1($gameKeyEvent);
    }
    public function clear_0(): void {
        $this->gameKeyEventList->clear_0();
    }
    public function removeNonAIInputGameKeyEvents_0(): void {
        $list = $this->gameKeyEventList;
        $gameKeyEvent = \JR::nul();
        $index = $list->size_0();
        for (; (\JR::preIncI(inout $index, -1, 'INT') >= 0); ) {
            $gameKeyEvent = $list->objectArray->a[$index];
            if (($gameKeyEvent->getSourceId_0() != 1)) {
                $list->removeAt_1($index);
            }
        }
    }
    public function update_0(): void {
        $removeList = $this->removalGameKeyEventList;
        $list = $this->gameKeyEventList;
        $size = $removeList->size_0();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $anyType = $removeList->objectArray->a[$index];
            $index2 = $list->size_0();
            for (; (\JR::preIncI(inout $index2, -1, 'INT') >= 0); ) {
                if ((\JR::same($list->objectArray->a[$index2], $anyType))) {
                    $list->removeAt_1($index2);
                }
            }
        }
        $removeList->clear_0();
    }
    public function getRemovalGameKeyEventList_0(): dynamic {
        return $this->removalGameKeyEventList;
    }
    public function getGameKeyEventList_0(): dynamic {
        return $this->gameKeyEventList;
    }
}

<<__DynamicallyCallable>>
function jclinit_GameInput(): void {
    \org\allbinary\game\input\GameInput::jclinit();
}

