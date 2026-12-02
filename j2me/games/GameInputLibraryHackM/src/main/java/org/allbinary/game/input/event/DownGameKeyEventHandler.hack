// Generated Code Do Not Modify
namespace org\allbinary\game\input\event;

class DownGameKeyEventHandler extends \org\allbinary\game\input\event\DownGameKeyEventHandlerBase {
    public dynamic $playerInputIdFactory = null;
    public static bool $jci_DownGameKeyEventHandler = false;
    public static dynamic $instance = null;
    public static dynamic $instanceArray = null;

    public static function jclinit(): void {
        if (self::$jci_DownGameKeyEventHandler) {
            return;
        }
        self::$jci_DownGameKeyEventHandler = true;
        self::$instance = (new \org\allbinary\game\input\event\DownGameKeyEventHandler())->jinit_DownGameKeyEventHandler_0();
        self::$instanceArray = \JR::arr(vec[(new \org\allbinary\game\input\event\DownGameKeyEventHandlerBase())->jinit_DownGameKeyEventHandlerBase_0(), (new \org\allbinary\game\input\event\DownGameKeyEventHandlerBase())->jinit_DownGameKeyEventHandlerBase_0(), (new \org\allbinary\game\input\event\DownGameKeyEventHandlerBase())->jinit_DownGameKeyEventHandlerBase_0(), (new \org\allbinary\game\input\event\DownGameKeyEventHandlerBase())->jinit_DownGameKeyEventHandlerBase_0(), (new \org\allbinary\game\input\event\DownGameKeyEventHandlerBase())->jinit_DownGameKeyEventHandlerBase_0(), (new \org\allbinary\game\input\event\DownGameKeyEventHandlerBase())->jinit_DownGameKeyEventHandlerBase_0()]);
    }

    public function initFields_DownGameKeyEventHandler(): this {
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
    public function jinit_DownGameKeyEventHandler_0(): this {
        $this->jinit_DownGameKeyEventHandlerBase_0();
        $this->initFields_DownGameKeyEventHandler();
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
function jclinit_DownGameKeyEventHandler(): void {
    \org\allbinary\game\input\event\DownGameKeyEventHandler::jclinit();
}

