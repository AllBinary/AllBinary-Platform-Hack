// Generated Code Do Not Modify
namespace org\allbinary\logic\system\security\licensing;

class StoreAppClientInformation extends \org\allbinary\logic\system\security\licensing\AbeClientInformation implements \org\allbinary\thirdparty\store\LongArrayIdentifierInterface {
    public dynamic $longArrayIdentifier = null;
    public static bool $jci_StoreAppClientInformation = false;

    public static function jclinit(): void {
        if (self::$jci_StoreAppClientInformation) {
            return;
        }
        self::$jci_StoreAppClientInformation = true;
    }

    public function initFields_StoreAppClientInformation(): this {
        return $this;
    }
    public function jinit_StoreAppClientInformation_5(dynamic $name, dynamic $version, dynamic $specialName, dynamic $shortName, dynamic $longArrayIdentifier): this {
        $this->jinit_AbeClientInformation_4($name, $version, $specialName, $shortName);
        $this->initFields_StoreAppClientInformation();
        $this->longArrayIdentifier = $longArrayIdentifier;
        return $this;
    }
    public function getLongArrayIdentifier_0(): dynamic {
        return $this->longArrayIdentifier;
    }
}

<<__DynamicallyCallable>>
function jclinit_StoreAppClientInformation(): void {
    \org\allbinary\logic\system\security\licensing\StoreAppClientInformation::jclinit();
}

