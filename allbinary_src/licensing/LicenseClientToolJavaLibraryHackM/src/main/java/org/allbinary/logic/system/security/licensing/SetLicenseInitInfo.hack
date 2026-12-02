// Generated Code Do Not Modify
namespace org\allbinary\logic\system\security\licensing;

class SetLicenseInitInfo extends \java\lang\Object_ {
    public dynamic $vector = null;
    public static bool $jci_SetLicenseInitInfo = false;
    public static dynamic $stdinput = null;

    public static function jclinit(): void {
        if (self::$jci_SetLicenseInitInfo) {
            return;
        }
        self::$jci_SetLicenseInitInfo = true;
        self::$stdinput = (new \java\io\BufferedReader())->jinit_BufferedReader_1((new \java\io\InputStreamReader())->jinit_InputStreamReader_1(\java\lang\System::$in));
    }

    public function initFields_SetLicenseInitInfo(): this {
        $this->vector = (new \org\allbinary\logic\system\security\licensing\BasicArrayListD())->jinit_BasicArrayListD_0();
        return $this;
    }
    public function jinit_SetLicenseInitInfo_1(dynamic $options): this {
        $this->jinit_Object_0();
        $this->initFields_SetLicenseInitInfo();
        \org\allbinary\business\init\LicenseInitInfoUtil::getInstance_0()->setFilePath_1((\JR::s(\org\allbinary\logic\system\security\licensing\PrintLicenseInitInfo::$PATH) . \JR::s(\org\allbinary\globals\PATH_GLOBALS::getInstance_0()->INIT_PATH)));
        $index = 1;
        for (; ($index < \JR::alen($options)); $index = \JR::i32($index + 1)) {
            $this->vector->add_1($options->a[$index]);
        }
        return $this;
    }
    public function getLicenseInitInfo_0(): dynamic {
        $licenseInitInfoUtil = \org\allbinary\business\init\LicenseInitInfoUtil::getInstance_0();
        if (\org\allbinary\logic\io\file\FileFactory::getInstance_0()->isFile_1($licenseInitInfoUtil->INITFILENAME)) {
            return $licenseInitInfoUtil->read_0();
        } else {
            return (new \org\allbinary\business\init\LicenseInitInfo())->jinit_LicenseInitInfo_0();
        }
    }
    public function createNewLicenseInitInfo_1(dynamic $licenceServerVector): void {
        try {
            if (($licenceServerVector === null)) {
                throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('null BasicArrayList Passed - Just Make Empty if you want'));
            }
            $licenseInitInfo = $this->getLicenseInitInfo_0();
            \java\lang\System::$out->println_1('License Serv Example: http://www.dartstatistics.com/LicServ/serverssl.php');
            $licenseInitInfo->clearServers_0();
            $file = (new \java\io\File())->jinit_File_1((\JR::s(\org\allbinary\logic\system\security\licensing\PrintLicenseInitInfo::$PATH) . 'licenseservers.txt'));
            $reader = (new \java\io\FileReader())->jinit_FileReader_1($file);
            $lineNumberReader = (new \java\io\LineNumberReader())->jinit_LineNumberReader_1($reader);
            while ($lineNumberReader->ready_0()) {
                $licenseInitInfo->addServer_1($lineNumberReader->readLine_0());
            }
            \org\allbinary\business\init\LicenseInitInfoUtil::getInstance_0()->write_1($licenseInitInfo);
            \org\allbinary\business\init\LicenseInitInfoUtil::getInstance_0()->read_0();
        } catch (\Throwable $jxN69176) {
            $jcN69176 = \JR::caught($jxN69176);
            if (($jcN69176 is \java\lang\Exception)) {
                $e = $jcN69176;
            \java\lang\System::$out->print_1(('Error: ' . \JR::str($e)));
            $e->printStackTrace_0();
            } else {
                throw $jxN69176;
            }
        }
    }
    public static function main_1(dynamic $args): void {
        $initInfo = (new \org\allbinary\logic\system\security\licensing\SetLicenseInitInfo())->jinit_SetLicenseInitInfo_1($args);
        $initInfo->createNewLicenseInitInfo_1((new \org\allbinary\logic\system\security\licensing\BasicArrayListD())->jinit_BasicArrayListD_0());
    }
}

<<__DynamicallyCallable>>
function jclinit_SetLicenseInitInfo(): void {
    \org\allbinary\logic\system\security\licensing\SetLicenseInitInfo::jclinit();
}

