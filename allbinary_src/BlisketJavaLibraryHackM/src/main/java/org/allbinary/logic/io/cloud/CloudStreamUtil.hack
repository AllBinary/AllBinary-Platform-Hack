// Generated Code Do Not Modify
namespace org\allbinary\logic\io;

class CloudStreamUtil extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public static bool $jci_CloudStreamUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_CloudStreamUtil) {
            return;
        }
        self::$jci_CloudStreamUtil = true;
        self::$instance = (new \org\allbinary\logic\io\CloudStreamUtil())->jinit_CloudStreamUtil_0();
    }

    public function initFields_CloudStreamUtil(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }

    public function jinit_CloudStreamUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_CloudStreamUtil();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function getFile_1(dynamic $file): dynamic {
        $inputStream = \org\allbinary\logic\io\AbFileInputStream::createFromAbFile_1($file);
        $available = $inputStream->available_0();
        if (($available > 0)) {
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEW)) {
                $this->logUtil->putF_3(('Cloud File Bytes: ' . ($available)), $this, 'processRequest()');
            }
        }
        return $inputStream;
    }
    public function getFileAnyWhere_1(dynamic $file): dynamic {
        $inputStream = (new \org\allbinary\logic\io\AbFileLocalInputStream())->jinit_AbFileLocalInputStream_1($file);
        $available = $inputStream->available_0();
        if (($available > 0)) {
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEW)) {
                $this->logUtil->putF_3(('Local File Bytes: ' . ($available)), $this, 'processRequest()');
            }
        } else {
            $inputStream = \org\allbinary\logic\io\AbFileInputStream::createFromAbFile_1($file);
            $available = $inputStream->available_0();
            if (($available > 0)) {
                if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                    $this->logUtil->putF_3(('Cloud File Bytes: ' . ($available)), $this, 'processRequest()');
                }
            }
        }
        return $inputStream;
    }
    public function getFileLocal_1(dynamic $file): dynamic {
        $inputStream = (new \org\allbinary\logic\io\AbFileLocalInputStream())->jinit_AbFileLocalInputStream_1($file);
        $available = $inputStream->available_0();
        if (($available > 0)) {
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEW)) {
                $this->logUtil->putF_3(('Local File Bytes: ' . ($available)), $this, 'processRequest()');
            }
        }
        return $inputStream;
    }
}

<<__DynamicallyCallable>>
function jclinit_CloudStreamUtil(): void {
    \org\allbinary\logic\io\CloudStreamUtil::jclinit();
}

