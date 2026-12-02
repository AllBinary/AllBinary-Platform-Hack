// Generated Code Do Not Modify
namespace org\allbinary\game;

class GameAdState extends \org\allbinary\business\advertisement\GameAdStateBase implements \org\allbinary\input\event\VirtualKeyboardEventListenerInterface {
    public static bool $jci_GameAdState = false;

    public static function jclinit(): void {
        if (self::$jci_GameAdState) {
            return;
        }
        self::$jci_GameAdState = true;
    }

    public function initFields_GameAdState(): this {
        return $this;
    }
    public function jinit_GameAdState_1(dynamic $adConfiguration): this {
        $this->jinit_GameAdStateBase_1($adConfiguration);
        $this->initFields_GameAdState();
        \org\allbinary\input\event\VirtualKeyboardEventHandler::getInstance_0()->addListenerInterface_1($this);
        return $this;
    }
    public function onVirtualKeyboardEvent_1(dynamic $virtualKeyboardEvent): void {
    }
    public function onEvent_1(dynamic $eventObject): void {
        parent::onEvent_1($eventObject);
    }
}

<<__DynamicallyCallable>>
function jclinit_GameAdState(): void {
    \org\allbinary\game\GameAdState::jclinit();
}

