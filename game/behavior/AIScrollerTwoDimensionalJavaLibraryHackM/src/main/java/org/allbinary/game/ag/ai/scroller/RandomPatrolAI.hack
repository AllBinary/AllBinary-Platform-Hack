// Generated Code Do Not Modify
namespace org\allbinary\game\ag\ai\scroller;

class RandomPatrolAI extends \org\allbinary\game\ag\ai\scroller\BasePatrolAI {
    public bool $changedDirection = false;
    public static bool $jci_RandomPatrolAI = false;

    public static function jclinit(): void {
        if (self::$jci_RandomPatrolAI) {
            return;
        }
        self::$jci_RandomPatrolAI = true;
    }

    public function initFields_RandomPatrolAI(): this {
        $this->changedDirection = true;
        return $this;
    }
    public function jinit_RandomPatrolAI_3(dynamic $hashtable, dynamic $ownerLayerInterface, dynamic $gameInput): this {
        $this->jinit_BasePatrolAI_3($hashtable, $ownerLayerInterface, $gameInput);
        $this->initFields_RandomPatrolAI();
        $this->updateRandomDistance_0();
        return $this;
    }
    public function updateRandomDistance_0(): void {
        $this->currentDistance = \org\allbinary\game\rand\MyRandomFactory::getInstance_0()->getAbsoluteNextInt_1(\JV::intValue_0($this->maxDistance));
    }
    public function processAI_1(dynamic $allBinaryLayerManager): void {
        parent::update_0();
        parent::processKeyAI_1($this->keyDirection);
        if ($this->changedDirection) {
            parent::processKeyAI_1(\javax\microedition\lcdui\Canvas::$KEY_NUM1);
            $this->updateRandomDistance_0();
            $this->changedDirection = false;
        }
    }
    public function nextDirection_0(): void {
        parent::nextDirection_0();
        $this->changedDirection = true;
    }
}

<<__DynamicallyCallable>>
function jclinit_RandomPatrolAI(): void {
    \org\allbinary\game\ag\ai\scroller\RandomPatrolAI::jclinit();
}

