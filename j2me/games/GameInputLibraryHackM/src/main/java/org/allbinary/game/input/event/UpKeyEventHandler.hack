// Generated Code Do Not Modify
namespace org\allbinary\game\input\event;

class UpKeyEventHandler extends \org\allbinary\game\input\event\UpKeyEventHandlerBase {
    public dynamic $playerInputIdFactory = null;
    public static bool $jci_UpKeyEventHandler = false;
    public static dynamic $instance = null;
    public static dynamic $instanceArray = null;

    public static function jclinit(): void {
        if (self::$jci_UpKeyEventHandler) {
            return;
        }
        self::$jci_UpKeyEventHandler = true;
        self::$instance = (new \org\allbinary\game\input\event\UpKeyEventHandler())->jinit_UpKeyEventHandler_0();
        self::$instanceArray = \JR::arr(vec[(new \org\allbinary\game\input\event\UpKeyEventHandlerBase())->jinit_UpKeyEventHandlerBase_0(), (new \org\allbinary\game\input\event\UpKeyEventHandlerBase())->jinit_UpKeyEventHandlerBase_0(), (new \org\allbinary\game\input\event\UpKeyEventHandlerBase())->jinit_UpKeyEventHandlerBase_0(), (new \org\allbinary\game\input\event\UpKeyEventHandlerBase())->jinit_UpKeyEventHandlerBase_0(), (new \org\allbinary\game\input\event\UpKeyEventHandlerBase())->jinit_UpKeyEventHandlerBase_0(), (new \org\allbinary\game\input\event\UpKeyEventHandlerBase())->jinit_UpKeyEventHandlerBase_0()]);
    }

    public function initFields_UpKeyEventHandler(): this {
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
    public function jinit_UpKeyEventHandler_0(): this {
        $this->jinit_UpKeyEventHandlerBase_0();
        $this->initFields_UpKeyEventHandler();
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
function jclinit_UpKeyEventHandler(): void {
    \org\allbinary\game\input\event\UpKeyEventHandler::jclinit();
}

