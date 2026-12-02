// Generated Code Do Not Modify
namespace org\allbinary\game\configuration\event;

class GameInitializedEvent extends \org\allbinary\logic\util\event\AllBinaryEventObject {
    public dynamic $resourceLoadingLevel = null;
    public int $level = 0;
    public static bool $jci_GameInitializedEvent = false;

    public static function jclinit(): void {
        if (self::$jci_GameInitializedEvent) {
            return;
        }
        self::$jci_GameInitializedEvent = true;
    }

    public function initFields_GameInitializedEvent(): this {
        $this->resourceLoadingLevel = \org\allbinary\game\resource\ResourceLoadingLevelFactory::getInstance_0()->LEVEL;
        return $this;
    }
    public function jinit_GameInitializedEvent_1(dynamic $anyType): this {
        $this->jinit_AllBinaryEventObject_1($anyType);
        $this->initFields_GameInitializedEvent();
        return $this;
    }
    public function setLevel_1(int $level): void {
        $this->level = $level;
        $this->resourceLoadingLevel = \org\allbinary\game\resource\ResourceLoadingLevelFactory::getInstance_0()->LEVEL;
    }
    public function getLevel_0(): int {
        return $this->level;
    }
    public function setResourceLoadingLevel_1(dynamic $resourceLoadingLevel): void {
        $this->resourceLoadingLevel = $resourceLoadingLevel;
        $this->level = $this->resourceLoadingLevel->getLevel_0();
    }
    public function getResourceLoadingLevel_0(): dynamic {
        return $this->resourceLoadingLevel;
    }
}

<<__DynamicallyCallable>>
function jclinit_GameInitializedEvent(): void {
    \org\allbinary\game\configuration\event\GameInitializedEvent::jclinit();
}

