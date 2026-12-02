// Generated Code Do Not Modify
namespace org\allbinary\bundle\logic\system\loader;

class CryptService extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $abCryptUtil = null;
    public static bool $jci_CryptService = false;

    public static function jclinit(): void {
        if (self::$jci_CryptService) {
            return;
        }
        self::$jci_CryptService = true;
    }

    public function initFields_CryptService(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->abCryptUtil = \org\allbinary\logic\system\security\AbCryptUtil::getInstance_0();
        return $this;
    }
    public function jinit_CryptService_0(): this {
        $this->jinit_Object_0();
        $this->initFields_CryptService();
        \org\allbinary\globals\Globals::getInstance_0()->init_2(\JR::getClass($this)->getClassLoader_0(), './');
        $this->logUtil->putF_3(('Set Globals: ' . \JR::s(\org\allbinary\globals\URLGLOBALS::getWebappPath_0())), $this, $this->commonStrings->CONSTRUCTOR);
        return $this;
    }
    public function getDecryptedInputStream_3(dynamic $abeClientInformation, dynamic $name, dynamic $inputStream): dynamic {
        try {
            $key = \org\allbinary\logic\system\security\AbKeys::getInstance_0()->getKey_2($abeClientInformation, $name);
            $decrypted = $this->abCryptUtil->decrypt_2($inputStream, $key);
            return (new \java\io\ByteArrayInputStream())->jinit_ByteArrayInputStream_1($decrypted);
        } catch (\Throwable $jxN70499) {
            $jcN70499 = \JR::caught($jxN70499);
            if (($jcN70499 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN70499;
            $this->showLicenseDialog_2($abeClientInformation, $e);
            } else if (($jcN70499 is \java\lang\Exception)) {
                $e = $jcN70499;
            $this->showLicenseDialog_2($abeClientInformation, $e);
            } else {
                throw $jxN70499;
            }
        }
        return null;
    }
    public function showLicenseDialog_2(dynamic $abeClientInformation, dynamic $e): void {
        try {
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->INIT, $e);
            $basicTextJDialog = (new \org\allbinary\gui\dialog\BasicTextJDialog())->jinit_BasicTextJDialog_1($e->getMessage_0());
            try {
                $abeLicenseInterface = \org\allbinary\logic\system\security\licensing\AbeLicenseInterfaceFactory::getInstance_0()->getLicenseInstance_1($abeClientInformation);
                if ((!\JR::same($abeLicenseInterface, \org\allbinary\logic\system\security\licensing\AbeNoLicense::getInstance_0()))) {
                    if ($abeLicenseInterface->isValid_0()) {
                        $basicTextJDialog->setText_1('Subscription Invalid');
                    }
                }
            } catch (\Throwable $jxN71079) {
                $jcN71079 = \JR::caught($jxN71079);
                if (($jcN71079 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                    $e2 = $jcN71079;
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->INIT, $e2);
                } else {
                    throw $jxN71079;
                }
            }
            $basicTextJDialog->addCloseListener_1((new \org\allbinary\gui\dialog\ExitCloseListener())->jinit_ExitCloseListener_0());
            $basicTextJDialog->setVisible_1(true);
        } catch (\Throwable $jxN70931) {
            $jcN70931 = \JR::caught($jxN70931);
            if (($jcN70931 is \java\lang\Exception)) {
                $e3 = $jcN70931;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->INIT, $e3);
            } else {
                throw $jxN70931;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_CryptService(): void {
    \org\allbinary\bundle\logic\system\loader\CryptService::jclinit();
}

