// Generated Code Do Not Modify
namespace org\allbinary\logic\system\os\env;

class RuntimeEnvironmentVariables extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public static bool $jci_RuntimeEnvironmentVariables = false;

    public static function jclinit(): void {
        if (self::$jci_RuntimeEnvironmentVariables) {
            return;
        }
        self::$jci_RuntimeEnvironmentVariables = true;
    }

    public function initFields_RuntimeEnvironmentVariables(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        return $this;
    }
    public function jinit_RuntimeEnvironmentVariables_0(): this {
        $this->jinit_Object_0();
        $this->initFields_RuntimeEnvironmentVariables();
        return $this;
    }
    public function getTest1_0(): dynamic {
        return \java\lang\System::getProperty_1('java.java.home');
    }
    public function getVariable_1(dynamic $var): dynamic {
        $environmentVariables = $this->get_0();
        return $environmentVariables->getProperty_1($var);
    }
    public function get_0(): dynamic {
        try {
            $process = \JR::nul();
            $environmentVariables = (new \java\util\Properties())->jinit_Properties_0();
            $operatingSystemInterface = \org\allbinary\logic\system\os\OperatingSystemFactory::getInstance_0()->getOperatingSystemInstance_0();
            $osName = $operatingSystemInterface->getName_0();
            $linuxCommand = 'env';
            $windowsCommand = 'cmd.exe /c set';
            $solarisCommand = $linuxCommand;
            $operatingSystems = \org\allbinary\logic\system\os\OperatingSystems::getInstance_0();
            if ((\JS::compareTo_1($osName, $operatingSystems->LINUX) == 0)) {
                $process = \java\lang\Runtime::getRuntime_0()->exec_1($linuxCommand);
            } else if ((\JS::indexOf_1($osName, $operatingSystems->WINDOWS) >= 0)) {
                $process = \java\lang\Runtime::getRuntime_0()->exec_1($windowsCommand);
            } else if ((\JS::compareTo_1($osName, $operatingSystems->SOLARIS) == 0)) {
                $process = \java\lang\Runtime::getRuntime_0()->exec_1($solarisCommand);
            } else {
                throw \JR::t((new \java\lang\Exception())->jinit_Exception_0());
            }
            $processInputStreamReader = (new \java\io\InputStreamReader())->jinit_InputStreamReader_1($process->getInputStream_0());
            $bufferedReader = (new \java\io\BufferedReader())->jinit_BufferedReader_1($processInputStreamReader);
            $keyValuePair = \JR::nul();
            while (((\JR::setL(inout $keyValuePair, $bufferedReader->readLine_0())) !== null)) {
                $index = \JS::indexOf_1($keyValuePair, 61);
                $key = \JS::substring_2($keyValuePair, 0, $index);
                $value = \JS::substring_1($keyValuePair, \JR::i32($index + 1));
                $environmentVariables->put_2($key, $value);
            }
            return $environmentVariables;
        } catch (\Throwable $jxN71190) {
            $jcN71190 = \JR::caught($jxN71190);
            if (($jcN71190 is \java\lang\Exception)) {
                $e = $jcN71190;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->OSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'get()', $e);
            }
            return null;
            } else {
                throw $jxN71190;
            }
        }
    }
    public function getTempDir_0(): dynamic {
        try {
            return \java\lang\System::getProperty_1('java.io.tmpdir');
        } catch (\Throwable $jxN72450) {
            $jcN72450 = \JR::caught($jxN72450);
            if (($jcN72450 is \java\lang\Exception)) {
                $e = $jcN72450;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->OSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'getTempDir()', $e);
            }
            return null;
            } else {
                throw $jxN72450;
            }
        }
    }
    public function getLibraryPath_0(): dynamic {
        try {
            return \java\lang\System::getProperty_1('java.library.path');
        } catch (\Throwable $jxN72688) {
            $jcN72688 = \JR::caught($jxN72688);
            if (($jcN72688 is \java\lang\Exception)) {
                $e = $jcN72688;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->OSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'getLibraryPath()', $e);
            }
            return null;
            } else {
                throw $jxN72688;
            }
        }
    }
    public function getClassPath_0(): dynamic {
        try {
            return \java\lang\System::getProperty_1('java.class.path');
        } catch (\Throwable $jxN72926) {
            $jcN72926 = \JR::caught($jxN72926);
            if (($jcN72926 is \java\lang\Exception)) {
                $e = $jcN72926;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->OSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'getClassPath()', $e);
            }
            return null;
            } else {
                throw $jxN72926;
            }
        }
    }
    public function updateLibraryPath_1(dynamic $libPath): void {
        try {
            $existingPath = $this->getLibraryPath_0();
            \java\lang\System::setProperty_2('java.library.path', ((\JR::s($libPath) . ':') . \JR::s($existingPath)));
        } catch (\Throwable $jxN73164) {
            $jcN73164 = \JR::caught($jxN73164);
            if (($jcN73164 is \java\lang\Exception)) {
                $e = $jcN73164;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->OSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'updateLibraryPath()', $e);
            }
            } else {
                throw $jxN73164;
            }
        }
    }
    public function getUserHome_0(): dynamic {
        try {
            return \java\lang\System::getProperty_1('user.home');
        } catch (\Throwable $jxN73483) {
            $jcN73483 = \JR::caught($jxN73483);
            if (($jcN73483 is \java\lang\Exception)) {
                $e = $jcN73483;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->OSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'getUserHome()', $e);
            }
            return null;
            } else {
                throw $jxN73483;
            }
        }
    }
    public function getUserDir_0(): dynamic {
        try {
            return \java\lang\System::getProperty_1('user.dir');
        } catch (\Throwable $jxN73721) {
            $jcN73721 = \JR::caught($jxN73721);
            if (($jcN73721 is \java\lang\Exception)) {
                $e = $jcN73721;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->OSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'getUserDir()', $e);
            }
            return null;
            } else {
                throw $jxN73721;
            }
        }
    }
    public function set_0(): void {
        try {
        } catch (\Throwable $jxN73959) {
            $jcN73959 = \JR::caught($jxN73959);
            if (($jcN73959 is \java\lang\Exception)) {
                $e = $jcN73959;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->OSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'get()', $e);
            }
            } else {
                throw $jxN73959;
            }
        }
    }
    public function setVariable_2(dynamic $var, dynamic $val): void {
        try {
            $process = \JR::nul();
            $operatingSystemInterface = \org\allbinary\logic\system\os\OperatingSystemFactory::getInstance_0()->getOperatingSystemInstance_0();
            $operatingSystems = \org\allbinary\logic\system\os\OperatingSystems::getInstance_0();
            $osName = $operatingSystemInterface->getName_0();
            $windowsCommand = ((('cmd.exe /c set' . \JR::s($var)) . '=') . \JR::s($val));
            if ((\JS::compareTo_1($osName, $operatingSystems->LINUX) == 0)) {
                throw \JR::t((new \java\lang\Exception())->jinit_Exception_0());
            } else if ((\JS::indexOf_1($osName, $operatingSystems->WINDOWS) >= 0)) {
                $process = \java\lang\Runtime::getRuntime_0()->exec_1($windowsCommand);
            } else if ((\JS::compareTo_1($osName, $operatingSystems->SOLARIS) == 0)) {
                throw \JR::t((new \java\lang\Exception())->jinit_Exception_0());
            } else {
                throw \JR::t((new \java\lang\Exception())->jinit_Exception_0());
            }
        } catch (\Throwable $jxN74155) {
            $jcN74155 = \JR::caught($jxN74155);
            if (($jcN74155 is \java\lang\Exception)) {
                $e = $jcN74155;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->OSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'setVariable()', $e);
            }
            } else {
                throw $jxN74155;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_RuntimeEnvironmentVariables(): void {
    \org\allbinary\logic\system\os\env\RuntimeEnvironmentVariables::jclinit();
}

