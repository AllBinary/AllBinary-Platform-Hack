// Generated Code Do Not Modify
namespace org\allbinary\logic\system\os;

class SystemProperties extends \java\lang\Object_ {
    public dynamic $commonStrings = null;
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
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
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
    public function getJavaHome_0(): dynamic {
        try {
            return \java\lang\System::getProperty_1('java.java.home');
        } catch (\Throwable $jxN67164) {
            $jcN67164 = \JR::caught($jxN67164);
            if (($jcN67164 is \java\lang\Exception)) {
                $e = $jcN67164;
            \org\allbinary\logic\communication\log\PreLogUtil::putOE_4($this->commonStrings->EXCEPTION, $this, 'getJavaHome()', $e);
            return \org\allbinary\logic\string\StringUtil::getInstance_0()->NULL_STRING;
            } else {
                throw $jxN67164;
            }
        }
    }
    public function getTempDir_0(): dynamic {
        try {
            return \java\lang\System::getProperty_1('java.io.tmpdir');
        } catch (\Throwable $jxN67366) {
            $jcN67366 = \JR::caught($jxN67366);
            if (($jcN67366 is \java\lang\Exception)) {
                $e = $jcN67366;
            \org\allbinary\logic\communication\log\PreLogUtil::putOE_4($this->commonStrings->EXCEPTION, $this, 'getTempDir()', $e);
            return \org\allbinary\logic\string\StringUtil::getInstance_0()->NULL_STRING;
            } else {
                throw $jxN67366;
            }
        }
    }
    public function getLibraryPath_0(): dynamic {
        try {
            return \java\lang\System::getProperty_1('java.library.path');
        } catch (\Throwable $jxN67555) {
            $jcN67555 = \JR::caught($jxN67555);
            if (($jcN67555 is \java\lang\Exception)) {
                $e = $jcN67555;
            \org\allbinary\logic\communication\log\PreLogUtil::putOE_4($this->commonStrings->EXCEPTION, $this, 'getLibraryPath()', $e);
            return \org\allbinary\logic\string\StringUtil::getInstance_0()->NULL_STRING;
            } else {
                throw $jxN67555;
            }
        }
    }
    public function getClassPath_0(): dynamic {
        try {
            return \java\lang\System::getProperty_1('java.class.path');
        } catch (\Throwable $jxN67753) {
            $jcN67753 = \JR::caught($jxN67753);
            if (($jcN67753 is \java\lang\Exception)) {
                $e = $jcN67753;
            \org\allbinary\logic\communication\log\PreLogUtil::putOE_4($this->commonStrings->EXCEPTION, $this, 'getClassPath()', $e);
            return \org\allbinary\logic\string\StringUtil::getInstance_0()->NULL_STRING;
            } else {
                throw $jxN67753;
            }
        }
    }
    public function getUserHome_0(): dynamic {
        try {
            return \java\lang\System::getProperty_1('user.home');
        } catch (\Throwable $jxN67947) {
            $jcN67947 = \JR::caught($jxN67947);
            if (($jcN67947 is \java\lang\Exception)) {
                $e = $jcN67947;
            \org\allbinary\logic\communication\log\PreLogUtil::putOE_4($this->commonStrings->EXCEPTION, $this, 'getUserHome()', $e);
            return \org\allbinary\logic\string\StringUtil::getInstance_0()->NULL_STRING;
            } else {
                throw $jxN67947;
            }
        }
    }
    public function getUserDir_0(): dynamic {
        try {
            return \java\lang\System::getProperty_1('user.dir');
        } catch (\Throwable $jxN68145) {
            $jcN68145 = \JR::caught($jxN68145);
            if (($jcN68145 is \java\lang\Exception)) {
                $e = $jcN68145;
            \org\allbinary\logic\communication\log\PreLogUtil::putOE_4($this->commonStrings->EXCEPTION, $this, 'getUserDir()', $e);
            return \org\allbinary\logic\string\StringUtil::getInstance_0()->NULL_STRING;
            } else {
                throw $jxN68145;
            }
        }
    }
    public function printUsage_1(dynamic $anyType): void {
        \java\lang\System::$out->println_1((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1('Usage: java -cp ')->append_1($this->getClassPath_0())->append_1(\org\allbinary\string\CommonSeps::getInstance_0()->SPACE)->append_1(\JR::getClass($anyType)->getName_0())->toString_0());
    }
}

<<__DynamicallyCallable>>
function jclinit_SystemProperties(): void {
    \org\allbinary\logic\system\os\SystemProperties::jclinit();
}

