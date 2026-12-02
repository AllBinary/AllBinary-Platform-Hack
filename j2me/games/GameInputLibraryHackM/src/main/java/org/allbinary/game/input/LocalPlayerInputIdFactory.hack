// Generated Code Do Not Modify
namespace org\allbinary\game\input;

class LocalPlayerInputIdFactory extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public int $MAX_NUMBER_OF_PLAYERS = 0;
    public int $MAX_FAST_DEVICEID = 0;
    public dynamic $deviceIdToplayerId = null;
    public dynamic $playerIdToDeviceId = null;
    public dynamic $playersInPlay = null;
    public int $totalDevicesMapped = 0;
    public static bool $jci_LocalPlayerInputIdFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_LocalPlayerInputIdFactory) {
            return;
        }
        self::$jci_LocalPlayerInputIdFactory = true;
        self::$instance = (new \org\allbinary\game\input\LocalPlayerInputIdFactory())->jinit_LocalPlayerInputIdFactory_0();
    }

    public function initFields_LocalPlayerInputIdFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->MAX_NUMBER_OF_PLAYERS = 6;
        $this->MAX_FAST_DEVICEID = 65;
        $this->deviceIdToplayerId = \JR::newArray($this->MAX_FAST_DEVICEID, 0);
        $this->playerIdToDeviceId = \JR::newArray($this->MAX_NUMBER_OF_PLAYERS, 0);
        $this->playersInPlay = \JR::newArray($this->MAX_NUMBER_OF_PLAYERS, false);
        $this->totalDevicesMapped = 0;
        return $this;
    }
    public function jinit_LocalPlayerInputIdFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_LocalPlayerInputIdFactory();
        $index = \JR::i32(\JR::alen($this->deviceIdToplayerId) - 1);
        for (; ($index >= 0); $index = \JR::i32($index - 1)) {
            $this->deviceIdToplayerId->a[$index] = -1;
        }
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function getDeviceId_1(int $playerInputId): int {
        return $this->playerIdToDeviceId->a[$playerInputId];
    }
    public function getPlayerForDevice_1(int $deviceId): int {
        $index = 0;
        if (($deviceId < $this->MAX_FAST_DEVICEID)) {
            $playerInputId = $this->deviceIdToplayerId->a[$deviceId];
            if (($playerInputId != -1)) {
                return $playerInputId;
            }
        } else {
            $index = \JR::i32($this->totalDevicesMapped - 1);
            for (; ($index >= 0); $index = \JR::i32($index - 1)) {
                if (($this->playerIdToDeviceId->a[$index] == $deviceId)) {
                    return $index;
                }
            }
        }
        $index = $this->totalDevicesMapped;
        if (($deviceId < $this->MAX_FAST_DEVICEID)) {
            $this->deviceIdToplayerId->a[$deviceId] = $index;
        } else {
            $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1('Added DeviceId: ')->appendint_1($deviceId)->append_1(' beyond fast Id list')->toString_0(), $this, 'getPlayerForDevice');
        }
        $this->playerIdToDeviceId->a[$index] = $deviceId;
        \org\allbinary\game\input\analog\AnalogLocationInputFactory::getInstance_0()->addPlayer_1($this->totalDevicesMapped);
        $this->totalDevicesMapped = \JR::i32($this->totalDevicesMapped + 1);
        $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1('Added DeviceId: ')->appendint_1($deviceId)->append_1(' at: ')->appendint_1($index)->append_1(' Total: ')->appendint_1($this->totalDevicesMapped)->toString_0(), $this, 'getPlayerForDevice');
        return $index;
    }
    public function getTotalDevicesInPlay_0(): int {
        $total = 0;
        $index = \JR::i32($this->totalDevicesMapped - 1);
        for (; ($index >= 0); $index = \JR::i32($index - 1)) {
            if (($this->playersInPlay->a[$index] == true)) {
                $total = \JR::i32($total + 1);
            }
        }
        return $total;
    }
    public function isPlayerInPlay_1(int $playerInputId): bool {
        return $this->playersInPlay->a[$playerInputId];
    }
    public function setPlayerInPlay_1(int $playerInputId): void {
        $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1('Setting PlayerInPlay with playerInputId: ')->appendint_1($playerInputId)->toString_0(), $this, 'setPlayerInPlay');
        $this->playersInPlay->a[$playerInputId] = true;
    }
    public function setPlayerOutOfPlay_1(int $playerInputId): void {
        $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1('Setting PlayerOutOfPlay with playerInputId: ')->appendint_1($playerInputId)->toString_0(), $this, 'setPlayerOutOfPlay');
        $this->playersInPlay->a[$playerInputId] = false;
    }
    public function getPlayersInPlay_0(): dynamic {
        return $this->playersInPlay;
    }
}

<<__DynamicallyCallable>>
function jclinit_LocalPlayerInputIdFactory(): void {
    \org\allbinary\game\input\LocalPlayerInputIdFactory::jclinit();
}

