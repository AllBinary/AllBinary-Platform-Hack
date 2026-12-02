// Generated Code Do Not Modify
namespace org\allbinary\logic\system\security\licensing;

class ClientInformation extends \java\lang\Object_ implements \org\allbinary\logic\system\security\licensing\AbeClientInformationInterface {
    public dynamic $operatingSystemInterface = null;
    public dynamic $tsUtil = null;
    public dynamic $name = null;
    public dynamic $shortName = null;
    public dynamic $version = null;
    public dynamic $specialName = null;
    public bool $hardSale = false;
    public dynamic $licenseId = null;
    public dynamic $licenseServers = null;
    public static bool $jci_ClientInformation = false;

    public static function jclinit(): void {
        if (self::$jci_ClientInformation) {
            return;
        }
        self::$jci_ClientInformation = true;
    }

    public function initFields_ClientInformation(): this {
        $this->operatingSystemInterface = \org\allbinary\logic\system\os\NoOperatingSystem::$NO_OPERATING_SYSTEM;
        $this->tsUtil = \org\allbinary\TsUtil::getInstance_0();
        $this->hardSale = true;
        $this->licenseId = \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
        $this->licenseServers = \org\allbinary\util\BasicArrayListUtil::getInstance_0()->getImmutableInstance_0();
        return $this;
    }
    public function jinit_ClientInformation_4(dynamic $name, dynamic $version, dynamic $specialName, dynamic $shortName): this {
        $this->jinit_Object_0();
        $this->initFields_ClientInformation();
        $this->name = $name;
        $this->version = $version;
        $this->specialName = $specialName;
        $this->shortName = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($shortName)->append_1(\org\allbinary\string\CommonSeps::getInstance_0()->UNDERSCORE)->append_1($version)->toString_0();
        $this->init_0();
        return $this;
    }
    public function init_0(): void {
    }
    public function getOperatingSystemInterface_0(): dynamic {
        return $this->operatingSystemInterface;
    }
    public function getName_0(): dynamic {
        return $this->name;
    }
    public function getSpecialName_0(): dynamic {
        return $this->specialName;
    }
    public function getVersion_0(): dynamic {
        return $this->version;
    }
    public function getLicenseId_0(): dynamic {
        return $this->licenseId;
    }
    public function getLicenseServers_0(): dynamic {
        return $this->licenseServers;
    }
    public function getLicenseServer_1(int $index): dynamic {
        return $this->licenseServers->objectArray->a[$index];
    }
    public function getNumberOfLicenseServers_0(): int {
        return $this->licenseServers->size_0();
    }
    public function toHashtable_0(): dynamic {
        $abeClientInformationData = \org\allbinary\logic\system\security\licensing\AbeClientInformationData::getInstance_0();
        $genericOperatingSystem = $this->getOperatingSystemInterface_0();
        $clientInfoHashtable = \org\allbinary\logic\StdUtil::getInstance_0()->createHashtable_0();
        $clientInfoHashtable->put_2($abeClientInformationData->NAME, $this->name);
        $clientInfoHashtable->put_2($abeClientInformationData->VERSION, $this->version);
        $clientInfoHashtable->put_2($abeClientInformationData->SPECIALNAME, $this->specialName);
        $clientInfoHashtable->put_2($abeClientInformationData->LICENSEID, $this->getLicenseId_0());
        $clientInfoHashtable->put_2($abeClientInformationData->OSNAME, $genericOperatingSystem->getName_0());
        $clientInfoHashtable->put_2($abeClientInformationData->OSARCH, $genericOperatingSystem->getArch_0());
        $clientInfoHashtable->put_2($abeClientInformationData->OSVERSION, $genericOperatingSystem->getVersion_0());
        $clientInfoHashtable->put_2($abeClientInformationData->OS, $genericOperatingSystem->toString_0());
        $hardwareInterface = \org\allbinary\logic\system\hardware\SystemHardwareFactory::getInstance_0()->getInstance_1($genericOperatingSystem);
        $hardwareString = $hardwareInterface->toString_0();
        $clientInfoHashtable->put_2($abeClientInformationData->HARDWARE, $hardwareString);
        return $clientInfoHashtable;
    }
    public function isSameId_1(dynamic $alicenseId): bool {
        if (($this->tsUtil->compareTo_2($this->getLicenseId_0(), $alicenseId) == 0)) {
            return true;
        } else {
            return false;
        }
    }
    public function isLargerOrDifferentServerList_1(dynamic $list): bool {
        $size = \JR::i32($list->size_0() - 1);
        $currentSize = \JR::i32($this->licenseServers->size_0() - 1);
        if (($size > $currentSize)) {
            return true;
        }
        $index = $size;
        for (; ($index >= 0); $index = \JR::i32($index - 1)) {
            $newServerName = $list->objectArray->a[$index];
            $index2 = $currentSize;
            for (; ($index2 >= 0); $index2 = \JR::i32($index2 - 1)) {
                $nextOldServerName = $this->licenseServers->objectArray->a[$index];
                if (($this->tsUtil->compareTo_2($newServerName, $nextOldServerName) != 0)) {
                    return true;
                }
            }
        }
        return false;
    }
    public function setHardSale_1(bool $hardSale): void {
        $this->hardSale = $hardSale;
    }
    public function isHardSale_0(): bool {
        return $this->hardSale;
    }
    public function setOperatingSystemInterface_1(dynamic $operatingSystemInterface): void {
        $this->operatingSystemInterface = $operatingSystemInterface;
    }
    public function setLicenseId_1(dynamic $licenseId): void {
        $this->licenseId = $licenseId;
    }
    public function setLicenseServers_1(dynamic $licenseServers): void {
        $this->licenseServers = $licenseServers;
    }
    public function toShortString_0(): dynamic {
        return $this->shortName;
    }
}

<<__DynamicallyCallable>>
function jclinit_ClientInformation(): void {
    \org\allbinary\logic\system\security\licensing\ClientInformation::jclinit();
}

