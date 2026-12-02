// Generated Code Do Not Modify
namespace org\allbinary\game\input\event;

class UpGameKeyEventHandler extends \org\allbinary\game\input\event\UpGameKeyEventHandlerBase {
    public dynamic $playerInputIdFactory = null;
    public static bool $jci_UpGameKeyEventHandler = false;
    public static dynamic $instance = null;
    public static dynamic $instanceArray = null;

    public static function jclinit(): void {
        if (self::$jci_UpGameKeyEventHandler) {
            return;
        }
        self::$jci_UpGameKeyEventHandler = true;
        self::$instance = (new \org\allbinary\game\input\event\UpGameKeyEventHandler())->jinit_UpGameKeyEventHandler_0();
        self::$instanceArray = \JR::arr(vec[(new \org\allbinary\game\input\event\UpGameKeyEventHandlerBase())->jinit_UpGameKeyEventHandlerBase_0(), (new \org\allbinary\game\input\event\UpGameKeyEventHandlerBase())->jinit_UpGameKeyEventHandlerBase_0(), (new \org\allbinary\game\input\event\UpGameKeyEventHandlerBase())->jinit_UpGameKeyEventHandlerBase_0(), (new \org\allbinary\game\input\event\UpGameKeyEventHandlerBase())->jinit_UpGameKeyEventHandlerBase_0(), (new \org\allbinary\game\input\event\UpGameKeyEventHandlerBase())->jinit_UpGameKeyEventHandlerBase_0(), (new \org\allbinary\game\input\event\UpGameKeyEventHandlerBase())->jinit_UpGameKeyEventHandlerBase_0()]);
    }

    public function initFields_UpGameKeyEventHandler(): this {
        $this->playerInputIdFactory = \org\allbinary\game\input\LocalPlayerInputIdFactory::getInstance_0();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function getInstanceForDevice_1(int $deviceId): dynamic {
        $playerInputId = $this->playerInputIdFactory->getPlayerForDevice_1($deviceId);
        return self::$instanceArray->a[$playerInputId];
    }
    public function getInstanceForPlayer_1(int $playerInputId): dynamic {
        return self::$instanceArray->a[$playerInputId];
    }
    public function jinit_UpGameKeyEventHandler_0(): this {
        $this->jinit_UpGameKeyEventHandlerBase_0();
        $this->initFields_UpGameKeyEventHandler();
        return $this;
    }
    public function removeAllListeners_0(): void {
        parent::removeAllListeners_0();
        $index = \JR::i32(\JR::alen(self::$instanceArray) - 1);
        for (; ($index >= 0); $index = \JR::i32($index - 1)) {
            self::$instanceArray->a[$index]->removeAllListeners_0();
        }
    }
    public function removeListenerSingleThreaded_1(dynamic $eventListenerInterface): void {
        parent::removeListenerSingleThreaded_1($eventListenerInterface);
        $index = \JR::i32(\JR::alen(self::$instanceArray) - 1);
        for (; ($index >= 0); $index = \JR::i32($index - 1)) {
            self::$instanceArray->a[$index]->removeListenerSingleThreaded_1($eventListenerInterface);
        }
    }
    public function removeListener_1(dynamic $eventListenerInterface): void {
        parent::removeListener_1($eventListenerInterface);
        $index = \JR::i32(\JR::alen(self::$instanceArray) - 1);
        for (; ($index >= 0); $index = \JR::i32($index - 1)) {
            self::$instanceArray->a[$index]->removeListener_1($eventListenerInterface);
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_UpGameKeyEventHandler(): void {
    \org\allbinary\game\input\event\UpGameKeyEventHandler::jclinit();
}

