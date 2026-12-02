// Generated Code Do Not Modify
namespace org\allbinary\business\init;

class LicenseInitInfoUtil extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $stringUtil = null;
    public dynamic $INITFILENAME = null;
    public dynamic $ABOUT = null;
    public dynamic $PRIVACY_POLICY = null;
    public dynamic $filePath = null;
    public static bool $jci_LicenseInitInfoUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_LicenseInitInfoUtil) {
            return;
        }
        self::$jci_LicenseInitInfoUtil = true;
        self::$instance = (new \org\allbinary\business\init\LicenseInitInfoUtil())->jinit_LicenseInitInfoUtil_0();
    }

    public function initFields_LicenseInitInfoUtil(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->stringUtil = \org\allbinary\logic\string\StringUtil::getInstance_0();
        $this->INITFILENAME = 'licenseinitdata.dat';
        $this->ABOUT = 'about';
        $this->PRIVACY_POLICY = 'privacy_policy';
        $this->filePath = $this->stringUtil->EMPTY_STRING;
        return $this;
    }

    public function jinit_LicenseInitInfoUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_LicenseInitInfoUtil();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function setFilePath_1(dynamic $filePath): void {
        $this->filePath = $filePath;
    }
    public function write_1(dynamic $initData): void {
        if ((\JR::same($this->filePath, $this->stringUtil->EMPTY_STRING))) {
            $this->filePath = (\JR::s(\org\allbinary\globals\URLGLOBALS::getMainPath_0()) . \JR::s(\org\allbinary\globals\PATH_GLOBALS::getInstance_0()->INIT_PATH));
        }
        try {
            $tsUtil = \org\allbinary\TsUtil::getInstance_0();
            $dataOutputStream = \org\allbinary\logic\io\DataOutputStreamFactory::getInstance_0()->getInstance_2($this->filePath, $this->INITFILENAME);
            $licenseIdCrypted = $tsUtil->getByteArray_1((new \org\allbinary\logic\system\security\crypt\WeakCrypt())->jinit_WeakCrypt_1(1)->encrypt_1($initData->getLicenseId_0()));
            $dataOutputStream->writeUTF_1(\org\allbinary\logic\system\security\crypt\DatabaseEncoder::encode_1($licenseIdCrypted));
            $numberOfLicenseServers = $initData->getNumberOfServers_0();
            $dataOutputStream->writeInt_1($numberOfLicenseServers);
            $licenseServerCrypted = \JR::nul();
            $index = 0;
            for (; ($index < $numberOfLicenseServers); $index = \JR::i32($index + 1)) {
                $licenseServerCrypted = $tsUtil->getByteArray_1((new \org\allbinary\logic\system\security\crypt\WeakCrypt())->jinit_WeakCrypt_1(3)->encrypt_1($initData->getServer_1($index)));
                $dataOutputStream->writeUTF_1(\org\allbinary\logic\system\security\crypt\DatabaseEncoder::encode_1($licenseServerCrypted));
            }
        } catch (\Throwable $jxN71137) {
            $jcN71137 = \JR::caught($jxN71137);
            if (($jcN71137 is \java\lang\Exception)) {
                $e = $jcN71137;
            $this->logUtil->put_4(('Command Failed: ' . \JR::s($this->INITFILENAME)), $this, 'write', $e);
            \org\allbinary\logic\io\FileStreamFactory::getInstance_0()->delete_2($this->filePath, $this->INITFILENAME);
            throw \JR::t($e);
            } else {
                throw $jxN71137;
            }
        }
    }
    public function read_0(): dynamic {
        return $this->readAgain_1(0);
    }
    public function readAgain_1(int $initializeCounter): dynamic {
        $METHOD_NAME = 'readAgain';
        if ((\JR::same($this->filePath, $this->stringUtil->EMPTY_STRING))) {
            $this->filePath = (\JR::s(\org\allbinary\globals\URLGLOBALS::getMainPath_0()) . \JR::s(\org\allbinary\globals\PATH_GLOBALS::getInstance_0()->INIT_PATH));
        }
        try {
            $this->logUtil->putF_3(('LicenseInitInfo File: ' . \JR::s($this->INITFILENAME)), $this, $METHOD_NAME);
            $fileStreamFactory = \org\allbinary\logic\io\FileStreamFactory::getInstance_0();
            $iFile = $fileStreamFactory->getFileInputStreamInstance_2($this->filePath, $this->INITFILENAME);
            if (($iFile !== null)) {
                $iData = (new \org\allbinary\logic\io\AbDataInputStream())->jinit_AbDataInputStream_1($iFile);
                $initInfo = (new \org\allbinary\business\init\LicenseInitInfo())->jinit_LicenseInitInfo_0();
                $decodedByteArray = \org\allbinary\logic\system\security\crypt\DatabaseEncoder::decode_1($iData->readUTF_0());
                $licenseIdDecoded = \JR::newString($decodedByteArray);
                $initInfo->setLicenseId_1((new \org\allbinary\logic\system\security\crypt\WeakCrypt())->jinit_WeakCrypt_1(1)->decrypt_1($licenseIdDecoded));
                $numberOfLicenseServers = $iData->readInt_0();
                $NEXT_FILE = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1(\org\allbinary\string\CommonLabels::getInstance_0()->NEXT)->append_1(' License Server From File: ')->toString_0();
                $licenseServerDecoded = \JR::nul();
                $index = 0;
                for (; ($index < $numberOfLicenseServers); $index = \JR::i32($index + 1)) {
                    $decodedByteArray = \org\allbinary\logic\system\security\crypt\DatabaseEncoder::decode_1($iData->readUTF_0());
                    $licenseServerDecoded = \JR::newString($decodedByteArray);
                    $initInfo->setServer_2((new \org\allbinary\logic\system\security\crypt\WeakCrypt())->jinit_WeakCrypt_1(3)->decrypt_1($licenseServerDecoded), $index);
                    $this->logUtil->putF_3((\JR::s($NEXT_FILE) . \JR::s($initInfo->getServer_1($index))), $this, $METHOD_NAME);
                }
                return $initInfo;
            } else {
                throw \JR::t((new \java\lang\Exception())->jinit_Exception_1(('Could Not Load License InitInfo: ' . \JR::s($this->INITFILENAME))));
            }
        } catch (\Throwable $jxN72196) {
            $jcN72196 = \JR::caught($jxN72196);
            if (($jcN72196 is \java\lang\Exception)) {
                $e = $jcN72196;
            try {
                $this->logUtil->put_4(('Command Failed: ' . \JR::s($this->INITFILENAME)), $this, $METHOD_NAME, $e);
            } catch (\Throwable $jxN73261) {
                $jcN73261 = \JR::caught($jxN73261);
                if (($jcN73261 is \java\lang\Exception)) {
                    $e2 = $jcN73261;
                $this->logUtil->put_4(('LicenseInitInfo Read Retry: ' . \JR::s($this->INITFILENAME)), $this, 'readAgain()', $e2);
                } else {
                    throw $jxN73261;
                }
            }
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1(('LicenseInitInfo Read Error: ' . \JR::s($this->INITFILENAME))));
            } else {
                throw $jxN72196;
            }
        }
    }
    public function getFilePath_0(): dynamic {
        return $this->filePath;
    }
}

<<__DynamicallyCallable>>
function jclinit_LicenseInitInfoUtil(): void {
    \org\allbinary\business\init\LicenseInitInfoUtil::jclinit();
}

