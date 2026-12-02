// Generated Code Do Not Modify
namespace org\allbinary\logic\system\os\android;

class AndroidSystemProperties extends \java\lang\Object_ {
    public dynamic $commonStrings = null;
    public static bool $jci_AndroidSystemProperties = false;
    public static dynamic $SINGLETON = null;

    public static function jclinit(): void {
        if (self::$jci_AndroidSystemProperties) {
            return;
        }
        self::$jci_AndroidSystemProperties = true;
        self::$SINGLETON = (new \org\allbinary\logic\system\os\android\AndroidSystemProperties())->jinit_AndroidSystemProperties_1(\org\allbinary\data\resource\ResourceUtil::getInstance_0()->getContext_0());
    }

    public function initFields_AndroidSystemProperties(): this {
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$SINGLETON;
    }
    public function jinit_AndroidSystemProperties_1(dynamic $context): this {
        $this->jinit_Object_0();
        $this->initFields_AndroidSystemProperties();
        return $this;
    }
    public function getDeviceId_0(): dynamic {
        return \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
    }
    public function getDeviceSoftwareVersion_0(): dynamic {
        return $this->commonStrings->DISABLE;
    }
    public function getLine1Number_0(): dynamic {
        return $this->commonStrings->DISABLE;
    }
    public function getNetworkCountryIso_0(): dynamic {
        return $this->commonStrings->DISABLE;
    }
    public function getNetworkOperator_0(): dynamic {
        return $this->commonStrings->DISABLE;
    }
    public function getNetworkOperatorName_0(): dynamic {
        return $this->commonStrings->DISABLE;
    }
    public function getSimCountryIso_0(): dynamic {
        return $this->commonStrings->DISABLE;
    }
    public function getSimOperator_0(): dynamic {
        return $this->commonStrings->DISABLE;
    }
    public function getSimOperatorName_0(): dynamic {
        return $this->commonStrings->DISABLE;
    }
    public function getSimSerialNumber_0(): dynamic {
        return $this->commonStrings->DISABLE;
    }
    public function getSubscriberId_0(): dynamic {
        return $this->commonStrings->DISABLE;
    }
    public function getVoiceMailAlphaTag_0(): dynamic {
        return $this->commonStrings->DISABLE;
    }
    public function getVoiceMailNumber_0(): dynamic {
        return $this->commonStrings->DISABLE;
    }
    public function getNetworkType_0(): int {
        return -1;
    }
    public function getPhoneType_0(): int {
        return -1;
    }
    public function getBoard_0(): dynamic {
        return \android\os\Build::$BOARD;
    }
    public function getBrand_0(): dynamic {
        return \android\os\Build::$BRAND;
    }
    public function getDevice_0(): dynamic {
        return \android\os\Build::$DEVICE;
    }
    public function getFingerprint_0(): dynamic {
        return \android\os\Build::$FINGERPRINT;
    }
    public function getHost_0(): dynamic {
        return \android\os\Build::$HOST;
    }
    public function getId_0(): dynamic {
        return \android\os\Build::$ID;
    }
    public function getModel_0(): dynamic {
        return \android\os\Build::$MODEL;
    }
    public function getProduct_0(): dynamic {
        return \android\os\Build::$PRODUCT;
    }
    public function getTags_0(): dynamic {
        return \android\os\Build::$TAGS;
    }
    public function getTime_0(): int {
        return \android\os\Build::$TIME;
    }
    public function getType_0(): dynamic {
        return \android\os\Build::$TYPE;
    }
    public function getUser_0(): dynamic {
        return \android\os\Build::$USER;
    }
}

<<__DynamicallyCallable>>
function jclinit_AndroidSystemProperties(): void {
    \org\allbinary\logic\system\os\android\AndroidSystemProperties::jclinit();
}

