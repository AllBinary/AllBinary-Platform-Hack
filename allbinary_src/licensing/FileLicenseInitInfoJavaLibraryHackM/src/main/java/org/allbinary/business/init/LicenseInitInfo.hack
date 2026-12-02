// Generated Code Do Not Modify
namespace org\allbinary\business\init;

class LicenseInitInfo extends \java\lang\Object_ {
    public dynamic $id = null;
    public dynamic $serverVector = null;
    public static bool $jci_LicenseInitInfo = false;

    public static function jclinit(): void {
        if (self::$jci_LicenseInitInfo) {
            return;
        }
        self::$jci_LicenseInitInfo = true;
    }

    public function initFields_LicenseInitInfo(): this {
        $this->id = \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
        $this->serverVector = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        return $this;
    }
    public function jinit_LicenseInitInfo_0(): this {
        $this->jinit_Object_0();
        $this->initFields_LicenseInitInfo();
        return $this;
    }
    public function getLicenseId_0(): dynamic {
        return $this->id;
    }
    public function getServer_1(int $index): dynamic {
        return $this->serverVector->objectArray->a[$index];
    }
    public function getNumberOfServers_0(): int {
        return $this->serverVector->size_0();
    }
    public function setLicenseId_1(dynamic $value): void {
        $this->id = $value;
    }
    public function clearServers_0(): void {
        $this->serverVector = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
    }
    public function setServer_2(dynamic $value, int $index): void {
        $this->serverVector->addAt_2($index, $value);
    }
    public function addServer_1(dynamic $value): void {
        $this->serverVector->add_1($value);
    }
    public function getServerList_0(): dynamic {
        return $this->serverVector;
    }
    public function setServerList_1(dynamic $servers): void {
        if ((\JR::same(\org\allbinary\debug\DebugFactory::getInstance_0(), \org\allbinary\debug\NoDebug::getInstance_0()))) {
            $this->serverVector = $servers;
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_LicenseInitInfo(): void {
    \org\allbinary\business\init\LicenseInitInfo::jclinit();
}

