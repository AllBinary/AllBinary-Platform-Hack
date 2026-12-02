// Generated Code Do Not Modify
namespace org\allbinary\business\init;

class InstallerInfo extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public static bool $jci_InstallerInfo = false;
    public static dynamic $instance = null;
    public static dynamic $INITFILENAME = 'installerdata.dat';
    public static dynamic $PACKAGE = null;
    public static dynamic $userName = null;
    public static dynamic $password = null;
    public static bool $hasRead = false;

    public static function jclinit(): void {
        if (self::$jci_InstallerInfo) {
            return;
        }
        self::$jci_InstallerInfo = true;
        self::$instance = (new \org\allbinary\business\init\InstallerInfo())->jinit_InstallerInfo_0();
        self::$PACKAGE = \org\allbinary\globals\PATH_GLOBALS::getInstance_0()->INIT_PATH;
        self::$userName = \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
        self::$password = \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
    }

    public function initFields_InstallerInfo(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_InstallerInfo_0(): this {
        $this->jinit_Object_0();
        $this->initFields_InstallerInfo();
        return $this;
    }
    public function write_0(): void {
        $FILEABPATH = (new \org\allbinary\logic\io\path\AbPath())->jinit_AbPath_2((\JR::s(\org\allbinary\globals\URLGLOBALS::getMainPath_0()) . \JR::s(self::$PACKAGE)), self::$INITFILENAME);
        try {
            $newFile = \org\allbinary\logic\io\file\AbFile::createAbFileFromAbPath_1($FILEABPATH);
            $newFile->createNewFile_0();
            $dataOutputStream = \org\allbinary\logic\io\DataOutputStreamFactory::getInstance_0()->getInstanceForAbFile_1($newFile);
            $cryptedUserName = \JV::getBytes_0((new \org\allbinary\logic\system\security\crypt\WeakCrypt())->jinit_WeakCrypt_1(1)->encrypt_1($this->getUserName_0()));
            $cryptedPassword = \JV::getBytes_0((new \org\allbinary\logic\system\security\crypt\WeakCrypt())->jinit_WeakCrypt_1(2)->encrypt_1($this->getPassword_0()));
            $dataOutputStream->writeUTF_1(\org\allbinary\logic\system\security\crypt\DatabaseEncoder::encode_1($cryptedUserName));
            $dataOutputStream->writeUTF_1(\org\allbinary\logic\system\security\crypt\DatabaseEncoder::encode_1($cryptedPassword));
            self::$hasRead = false;
        } catch (\Throwable $jxN72783) {
            $jcN72783 = \JR::caught($jxN72783);
            if (($jcN72783 is \java\lang\Exception)) {
                $e = $jcN72783;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->PRELOADERERROR)) {
                $this->logUtil->putF_3('Failed', $this, 'write');
            }
            throw \JR::t($e);
            } else {
                throw $jxN72783;
            }
        }
    }
    public function read_0(): void {
        $FILEABPATH = (new \org\allbinary\logic\io\path\AbPath())->jinit_AbPath_2((\JR::s(\org\allbinary\globals\URLGLOBALS::getMainPath_0()) . \JR::s(self::$PACKAGE)), self::$INITFILENAME);
        try {
            $file = \org\allbinary\logic\io\file\AbFile::createAbFileFromAbPath_1($FILEABPATH);
            if ($file->isFile_0()) {
                $iFile = (new \org\allbinary\logic\io\AbFileLocalInputStream())->jinit_AbFileLocalInputStream_1($file);
                $iData = (new \org\allbinary\logic\io\AbDataInputStream())->jinit_AbDataInputStream_1($iFile);
                $decryptedUserName = \JR::newString(\org\allbinary\logic\system\security\crypt\DatabaseEncoder::decode_1($iData->readUTF_0()));
                $decryptedPassword = \JR::newString(\org\allbinary\logic\system\security\crypt\DatabaseEncoder::decode_1($iData->readUTF_0()));
                $this->setUserName_1((new \org\allbinary\logic\system\security\crypt\WeakCrypt())->jinit_WeakCrypt_1(1)->decrypt_1($decryptedUserName));
                $this->setPassword_1((new \org\allbinary\logic\system\security\crypt\WeakCrypt())->jinit_WeakCrypt_1(2)->decrypt_1($decryptedPassword));
            } else {
                if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->PRELOADER)) {
                    $this->logUtil->putF_3(('Not a File - Failed Loading: ' . \JR::s($FILEABPATH->toString_0())), $this, 'read');
                }
            }
        } catch (\Throwable $jxN73491) {
            $jcN73491 = \JR::caught($jxN73491);
            if (($jcN73491 is \java\lang\Exception)) {
                $e = $jcN73491;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->PRELOADERERROR)) {
                $this->logUtil->putF_3('Failed', $this, 'read');
            }
            } else {
                throw $jxN73491;
            }
        }
    }
    public static function setHasRead_1(bool $value): void {
        self::$hasRead = $value;
    }
    public function setUserName_1(dynamic $userName): void {
        self::$userName = $userName;
    }
    public function setPassword_1(dynamic $password): void {
        self::$password = $password;
    }
    public function updateIfNeeded_0(): void {
        if ((!self::$hasRead)) {
            self::$hasRead = true;
            $this->read_0();
            if (((self::$userName === null) || (self::$password === null))) {
                if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->PRELOADER)) {
                    $this->logUtil->putF_3('Failed', $this, 'updateIfNeeded');
                }
            }
        }
    }
    public function getUserName_0(): dynamic {
        $this->updateIfNeeded_0();
        return self::$userName;
    }
    public function getPassword_0(): dynamic {
        $this->updateIfNeeded_0();
        return self::$password;
    }
    public function isValid_2(dynamic $userName, dynamic $password): bool {
        $this->updateIfNeeded_0();
        if (((((self::$userName !== null) && (\JS::compareTo_1(self::$userName, $userName) == 0)) && (self::$password !== null)) && (\JS::compareTo_1(self::$password, $password) == 0))) {
            return true;
        }
        return false;
    }
}

<<__DynamicallyCallable>>
function jclinit_InstallerInfo(): void {
    \org\allbinary\business\init\InstallerInfo::jclinit();
}

