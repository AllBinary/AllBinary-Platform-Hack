// Generated Code Do Not Modify
namespace org\allbinary\logic\system\security\licensing\registration;

class RegistrationConfiguration extends \java\lang\Object_ {
    public dynamic $registrationCode = null;
    public dynamic $NAME = null;
    public static bool $jci_RegistrationConfiguration = false;
    public static dynamic $SINGLETON = null;

    public static function jclinit(): void {
        if (self::$jci_RegistrationConfiguration) {
            return;
        }
        self::$jci_RegistrationConfiguration = true;
        self::$SINGLETON = (new \org\allbinary\logic\system\security\licensing\registration\RegistrationConfiguration())->jinit_RegistrationConfiguration_0();
    }

    public function initFields_RegistrationConfiguration(): this {
        $this->registrationCode = 'No Registration Code';
        $this->NAME = 'registrationid';
        return $this;
    }
    public function jinit_RegistrationConfiguration_0(): this {
        $this->jinit_Object_0();
        $this->initFields_RegistrationConfiguration();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$SINGLETON;
    }
    public function read_0(): void {
    }
    public function write_0(): void {
    }
    public function toString_0(): dynamic {
        return (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1('Registration Code: ')->append_1($this->getRegistrationCode_0())->toString_0();
    }
    public function setRegistrationCode_1(dynamic $registrationCode): void {
        $this->registrationCode = $registrationCode;
    }
    public function getRegistrationCode_0(): dynamic {
        return $this->registrationCode;
    }
}

<<__DynamicallyCallable>>
function jclinit_RegistrationConfiguration(): void {
    \org\allbinary\logic\system\security\licensing\registration\RegistrationConfiguration::jclinit();
}

