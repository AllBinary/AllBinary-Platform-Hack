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
        } catch (\Throwable $jxN69623) {
            $jcN69623 = \JR::caught($jxN69623);
            if (($jcN69623 is \java\lang\Exception)) {
                $e = $jcN69623;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->OSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'get()', $e);
            }
            return null;
            } else {
                throw $jxN69623;
            }
        }
    }
    public function getTempDir_0(): dynamic {
        try {
            return \java\lang\System::getProperty_1('java.io.tmpdir');
        } catch (\Throwable $jxN70883) {
            $jcN70883 = \JR::caught($jxN70883);
            if (($jcN70883 is \java\lang\Exception)) {
                $e = $jcN70883;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->OSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'getTempDir()', $e);
            }
            return null;
            } else {
                throw $jxN70883;
            }
        }
    }
    public function getLibraryPath_0(): dynamic {
        try {
            return \java\lang\System::getProperty_1('java.library.path');
        } catch (\Throwable $jxN71121) {
            $jcN71121 = \JR::caught($jxN71121);
            if (($jcN71121 is \java\lang\Exception)) {
                $e = $jcN71121;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->OSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'getLibraryPath()', $e);
            }
            return null;
            } else {
                throw $jxN71121;
            }
        }
    }
    public function getClassPath_0(): dynamic {
        try {
            return \java\lang\System::getProperty_1('java.class.path');
        } catch (\Throwable $jxN71359) {
            $jcN71359 = \JR::caught($jxN71359);
            if (($jcN71359 is \java\lang\Exception)) {
                $e = $jcN71359;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->OSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'getClassPath()', $e);
            }
            return null;
            } else {
                throw $jxN71359;
            }
        }
    }
    public function updateLibraryPath_1(dynamic $libPath): void {
        try {
            $existingPath = $this->getLibraryPath_0();
            \java\lang\System::setProperty_2('java.library.path', ((\JR::s($libPath) . ':') . \JR::s($existingPath)));
        } catch (\Throwable $jxN71597) {
            $jcN71597 = \JR::caught($jxN71597);
            if (($jcN71597 is \java\lang\Exception)) {
                $e = $jcN71597;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->OSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'updateLibraryPath()', $e);
            }
            } else {
                throw $jxN71597;
            }
        }
    }
    public function getUserHome_0(): dynamic {
        try {
            return \java\lang\System::getProperty_1('user.home');
        } catch (\Throwable $jxN71916) {
            $jcN71916 = \JR::caught($jxN71916);
            if (($jcN71916 is \java\lang\Exception)) {
                $e = $jcN71916;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->OSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'getUserHome()', $e);
            }
            return null;
            } else {
                throw $jxN71916;
            }
        }
    }
    public function getUserDir_0(): dynamic {
        try {
            return \java\lang\System::getProperty_1('user.dir');
        } catch (\Throwable $jxN72154) {
            $jcN72154 = \JR::caught($jxN72154);
            if (($jcN72154 is \java\lang\Exception)) {
                $e = $jcN72154;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->OSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'getUserDir()', $e);
            }
            return null;
            } else {
                throw $jxN72154;
            }
        }
    }
    public function set_0(): void {
        try {
        } catch (\Throwable $jxN72392) {
            $jcN72392 = \JR::caught($jxN72392);
            if (($jcN72392 is \java\lang\Exception)) {
                $e = $jcN72392;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->OSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'get()', $e);
            }
            } else {
                throw $jxN72392;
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
        } catch (\Throwable $jxN72588) {
            $jcN72588 = \JR::caught($jxN72588);
            if (($jcN72588 is \java\lang\Exception)) {
                $e = $jcN72588;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->OSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'setVariable()', $e);
            }
            } else {
                throw $jxN72588;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_RuntimeEnvironmentVariables(): void {
    \org\allbinary\logic\system\os\env\RuntimeEnvironmentVariables::jclinit();
}

