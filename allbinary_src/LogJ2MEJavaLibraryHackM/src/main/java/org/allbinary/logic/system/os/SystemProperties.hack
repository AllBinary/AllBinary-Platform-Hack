// Generated Code Do Not Modify
namespace org\allbinary\logic\system\os;

class SystemProperties extends \java\lang\Object_ {
    public dynamic $OS_NAME = null;
    public dynamic $OS_ARCH = null;
    public dynamic $OS_VERSION = null;
    public dynamic $USER_HOME = null;
    public static bool $jci_SystemProperties = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_SystemProperties) {
            return;
        }
        self::$jci_SystemProperties = true;
        self::$instance = (new \org\allbinary\logic\system\os\SystemProperties())->jinit_SystemProperties_0();
    }

    public function initFields_SystemProperties(): this {
        $this->OS_NAME = 'os.name';
        $this->OS_ARCH = 'os.arch';
        $this->OS_VERSION = 'os.version';
        $this->USER_HOME = 'user.home';
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_SystemProperties_0(): this {
        $this->jinit_Object_0();
        $this->initFields_SystemProperties();
        return $this;
    }
    public function getName_0(): dynamic {
        return \java\lang\System::getProperty_1($this->OS_NAME);
    }
    public function getArch_0(): dynamic {
        return \java\lang\System::getProperty_1($this->OS_ARCH);
    }
    public function getVersion_0(): dynamic {
        return \java\lang\System::getProperty_1($this->OS_VERSION);
    }
    public function getUserHomePath_0(): dynamic {
        return \java\lang\System::getProperty_1($this->USER_HOME);
    }
}

<<__DynamicallyCallable>>
function jclinit_SystemProperties(): void {
    \org\allbinary\logic\system\os\SystemProperties::jclinit();
}

