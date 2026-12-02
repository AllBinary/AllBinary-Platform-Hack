// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\transform\template\customizer\widgets\logo;

class LogoImageFileUtil extends \java\lang\Object_ {
    public dynamic $directory = null;
    public dynamic $fileName = null;
    public dynamic $imageFileAbPath = null;
    public static bool $jci_LogoImageFileUtil = false;

    public static function jclinit(): void {
        if (self::$jci_LogoImageFileUtil) {
            return;
        }
        self::$jci_LogoImageFileUtil = true;
    }

    public function initFields_LogoImageFileUtil(): this {
        $this->directory = \org\allbinary\logic\io\file\directory\Directory::getInstance_0();
        return $this;
    }
    public function jinit_LogoImageFileUtil_2(dynamic $imageAbPath, dynamic $imageFile): this {
        $this->jinit_Object_0();
        $this->initFields_LogoImageFileUtil();
        $this->fileName = $imageFile;
        $this->imageFileAbPath = $imageAbPath;
        return $this;
    }
    public function saveFiles_1(dynamic $fileItem): void {
        if (($this->fileName === null)) {
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('Image File Name Was Null'));
        }
        if ((!$this->directory->create_1($this->imageFileAbPath))) {
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('Unable to save file to non creatable directory'));
        }
        $originalImageFile = \org\allbinary\logic\io\file\AbFile::createAbFile_1((\JR::s($this->imageFileAbPath->toString_0()) . \JR::s($this->fileName)));
        $originalImageFile->createNewFile_0();
        \org\allbinary\logic\io\file\FileUtil::getInstance_0()->write_2((new \java\io\ByteArrayInputStream())->jinit_ByteArrayInputStream_1($fileItem->get_0()), $originalImageFile);
    }
}

<<__DynamicallyCallable>>
function jclinit_LogoImageFileUtil(): void {
    \org\allbinary\logic\visual\transform\template\customizer\widgets\logo\LogoImageFileUtil::jclinit();
}

