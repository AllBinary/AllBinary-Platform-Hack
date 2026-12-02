// Generated Code Do Not Modify
namespace org\allbinary\game\ag\ai;

class MultiKeyPressesAI extends \org\allbinary\game\ag\ai\KeyPressesAI {
    public dynamic $toggleTimeHelper = null;
    public dynamic $gameTickTimeDelayHelper = null;
    public static bool $jci_MultiKeyPressesAI = false;

    public static function jclinit(): void {
        if (self::$jci_MultiKeyPressesAI) {
            return;
        }
        self::$jci_MultiKeyPressesAI = true;
    }

    public function initFields_MultiKeyPressesAI(): this {
        $this->toggleTimeHelper = (new \org\allbinary\time\TimeDelayHelper())->jinit_TimeDelayHelper_1(600);
        $this->gameTickTimeDelayHelper = \org\allbinary\time\GameTickTimeDelayHelperFactory::getInstance_0();
        return $this;
    }
    public function jinit_MultiKeyPressesAI_3(dynamic $hashtable, dynamic $ownerLayerInterface, dynamic $gameInput): this {
        $this->jinit_KeyPressesAI_3($hashtable, $ownerLayerInterface, $gameInput);
        $this->initFields_MultiKeyPressesAI();
        $this->update_0();
        return $this;
    }
    public function processAI_1(dynamic $allBinaryLayerManager): void {
    }
    public function update_0(): void {
        $gameInput = $this->getGameInput_0();
        $keys = $this->keys;
        $size = \JR::alen($keys);
        if ($this->isOn_0()) {
            $index = 0;
            for (; ($index < $size); $index = \JR::i32($index + 1)) {
                $key = \JV::intValue_0($keys->a[$index]);
                if (($key != -1)) {
                    $gameInput->add_1($this->gameKeyEventFactory->getInstanceForKey_2($this, $key));
                }
            }
        } else {
            $index = 0;
            for (; ($index < $size); $index = \JR::i32($index + 1)) {
                $key = \JV::intValue_0($keys->a[$index]);
                if (($key != -1)) {
                    $gameInput->addForRemoval_1($this->gameKeyEventFactory->getInstanceForKey_2($this, $key));
                }
            }
        }
    }
    public function toggle_0(): void {
        if ($this->toggleTimeHelper->isTime_1($this->gameTickTimeDelayHelper->startTime)) {
            parent::toggle_0();
            $this->update_0();
        }
    }
    public function disable_0(): void {
        if ($this->toggleTimeHelper->isTime_1($this->gameTickTimeDelayHelper->startTime)) {
            parent::disable_0();
            $this->update_0();
        }
    }
    public function enable_0(): void {
        if ($this->toggleTimeHelper->isTime_1($this->gameTickTimeDelayHelper->startTime)) {
            parent::enable_0();
            $this->update_0();
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_MultiKeyPressesAI(): void {
    \org\allbinary\game\ag\ai\MultiKeyPressesAI::jclinit();
}

