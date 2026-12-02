// Generated Code Do Not Modify
namespace org\allbinary\game\input\event;

class GameKeyEvent extends \org\allbinary\logic\util\event\AllBinaryEventObject {
    public int $sourceId = 0;
    public bool $repeated = false;
    public int $key = 0;
    public int $gameActionKey = 0;
    public int $originalKey = 0;
    public static bool $jci_GameKeyEvent = false;
    public static dynamic $NONE = null;

    public static function jclinit(): void {
        if (self::$jci_GameKeyEvent) {
            return;
        }
        self::$jci_GameKeyEvent = true;
        self::$NONE = (new \org\allbinary\game\input\event\GameKeyEvent())->jinit_GameKeyEvent_6(\org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT, -1, -1, -1, -1, false);
    }

    public function initFields_GameKeyEvent(): this {
        return $this;
    }
    public static function createEvent_3(dynamic $anyType, int $sourceId, int $key): dynamic {
        return (new \org\allbinary\game\input\event\GameKeyEvent())->jinit_GameKeyEvent_6($anyType, $sourceId, 0, 0, $key, false);
    }
    public function jinit_GameKeyEvent_6(dynamic $anyType, int $sourceId, int $originalKey, int $gameActionKey, int $key, bool $repeated): this {
        $this->jinit_AllBinaryEventObject_1($anyType);
        $this->initFields_GameKeyEvent();
        $this->sourceId = $sourceId;
        $this->setOriginalKey_1($originalKey);
        $this->key = $key;
        $this->setGameActionKey_1($gameActionKey);
        $this->setRepeatEvents_1($repeated);
        return $this;
    }
    public function init_1(dynamic $anyType): void {
        $this->setSource_1($anyType);
    }
    public function setRepeatEvents_1(bool $repeated): void {
        $this->repeated = $repeated;
    }
    public function hasRepeatEvents_0(): bool {
        return $this->repeated;
    }
    public function getKey_0(): int {
        return $this->key;
    }
    public function toString_0(): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1("\nKey: ");
        $stringBuffer->appendint_1($this->getKey_0());
        return $stringBuffer->toString_0();
    }
    public function getOriginalKey_0(): int {
        return $this->originalKey;
    }
    public function setOriginalKey_1(int $originalKey): void {
        $this->originalKey = $originalKey;
    }
    public function getGameActionKey_0(): int {
        return $this->gameActionKey;
    }
    public function setGameActionKey_1(int $gameActionKey): void {
        $this->gameActionKey = $gameActionKey;
    }
    public function getSourceId_0(): int {
        return $this->sourceId;
    }
}

<<__DynamicallyCallable>>
function jclinit_GameKeyEvent(): void {
    \org\allbinary\game\input\event\GameKeyEvent::jclinit();
}

