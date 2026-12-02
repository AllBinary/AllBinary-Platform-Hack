// Generated Code Do Not Modify
namespace org\allbinary\game\ag\ai;

class KeyPressesAI extends \org\allbinary\game\ai\BasicAI {
    public bool $on = false;
    public dynamic $keys = null;
    public static bool $jci_KeyPressesAI = false;

    public static function jclinit(): void {
        if (self::$jci_KeyPressesAI) {
            return;
        }
        self::$jci_KeyPressesAI = true;
    }

    public function initFields_KeyPressesAI(): this {
        $this->on = true;
        return $this;
    }
    public function jinit_KeyPressesAI_3(dynamic $hashtable, dynamic $ownerLayerInterface, dynamic $gameInput): this {
        $this->jinit_BasicAI_2($ownerLayerInterface, $gameInput);
        $this->initFields_KeyPressesAI();
        $this->keys = \JR::newArray($hashtable->size_0(), null);
        $objectArray = \org\allbinary\util\HashtableUtil::getInstance_0()->getKeysAsArray_1($hashtable);
        $size = \JR::alen($objectArray);
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $this->keys->a[$index] = $hashtable->get_1($objectArray->a[$index]);
        }
        return $this;
    }
    public function processAI_1(dynamic $allBinaryLayerManager): void {
        if ($this->on) {
            $index = 0;
            for (; ($index < \JR::alen($this->keys)); $index = \JR::i32($index + 1)) {
                parent::processKeyAI_1(\JV::intValue_0($this->keys->a[$index]));
            }
        }
    }
    public function toggle_0(): void {
        if ($this->isOn_0()) {
            $this->setOn_1(false);
        } else {
            $this->setOn_1(true);
        }
    }
    public function disable_0(): void {
        $this->setOn_1(false);
    }
    public function enable_0(): void {
        $this->setOn_1(true);
    }
    public function setOn_1(bool $on): void {
        $this->on = $on;
    }
    public function isOn_0(): bool {
        return $this->on;
    }
}

<<__DynamicallyCallable>>
function jclinit_KeyPressesAI(): void {
    \org\allbinary\game\ag\ai\KeyPressesAI::jclinit();
}

