// Generated Code Do Not Modify
namespace org\allbinary\logic\io\file\zip;

class ZipFileUtil extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public static bool $jci_ZipFileUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_ZipFileUtil) {
            return;
        }
        self::$jci_ZipFileUtil = true;
        self::$instance = (new \org\allbinary\logic\io\file\zip\ZipFileUtil())->jinit_ZipFileUtil_0();
    }

    public function initFields_ZipFileUtil(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        return $this;
    }

    public function jinit_ZipFileUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ZipFileUtil();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function create_2(dynamic $outFilename, dynamic $fileBasicArrayList): void {
        try {
            $zipFile = \org\allbinary\logic\io\file\AbFile::createAbFile_1($outFilename);
            if ($zipFile->exists_0()) {
                $zipFile->delete_0();
            }
            $zipFile->createNewFile_0();
            $outputStream = (new \java\util\zip\ZipOutputStream())->jinit_ZipOutputStream_1(\org\allbinary\logic\io\AbFileOutputStream::createFromAbFile_1($zipFile));
            $streamUtil = \org\allbinary\logic\io\StreamUtil::getInstance_0();
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            $byteArray = \JR::newArray(16384, 0);
            $fileInputStream = \JR::nul();
            $size = $fileBasicArrayList->size_0();
            $current = 0;
            $i = 0;
            for (; ($i < $size); $i = \JR::i32($i + 1)) {
                $file = $fileBasicArrayList->get_1($i);
                if ($file->isDirectory_0()) {
                } else if ($file->isFile_0()) {
                    $stringBuffer->delete_2(0, $stringBuffer->length_0());
                    $stringBuffer->appendint_1($current);
                    $stringBuffer->append_1(' Creating Zip File Entry: ');
                    $stringBuffer->append_1($file->getPath_0());
                    $this->logUtil->putF_3($stringBuffer->toString_0(), $this, 'create()');
                    try {
                        $fileInputStream = \org\allbinary\logic\io\AbFileInputStream::createFromAbFile_1($file);
                        $outputStream->putNextEntry_1((new \java\util\zip\ZipEntry())->jinit_ZipEntry_1($file->getPath_0()));
                        $streamUtil->get_3($fileInputStream, $outputStream, $byteArray);
                        $outputStream->closeEntry_0();
                        $streamUtil->close_1($fileInputStream);
                    } catch (\Throwable $jxN72778) {
                        $jcN72778 = \JR::caught($jxN72778);
                        if (($jcN72778 is \java\lang\Exception)) {
                            $e = $jcN72778;
                        $this->logUtil->putF_3(('Skipping File (Probably Local): ' . \JR::s($file->getPath_0())), $this, 'create()');
                        } else {
                            throw $jxN72778;
                        }
                    }
                }
                $current = \JR::i32($current + 1);
            }
            $streamUtil->close_1($outputStream);
        } catch (\Throwable $jxN72010) {
            $jcN72010 = \JR::caught($jxN72010);
            if (($jcN72010 is \java\lang\Exception)) {
                $e = $jcN72010;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'create', $e);
            } else {
                throw $jxN72010;
            }
        }
    }
    public function unzip_3(dynamic $path, dynamic $zipFile, dynamic $fileName): void {
        $buffer = \JR::newArray(16384, 0);
        $inputStream = \JR::nul();
        try {
            $inputStream = (new \java\util\zip\ZipInputStream())->jinit_ZipInputStream_1(\org\allbinary\logic\io\AbFileInputStream::createFromAbFile_1($zipFile));
            $zipEntry = \JR::nul();
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            $fileUtil = \org\allbinary\logic\io\file\FileUtil::getInstance_0();
            while (((\JR::setL(inout $zipEntry, $inputStream->getNextEntry_0())) !== null)) {
                $entryName = $zipEntry->getName_0();
                if ($zipEntry->isDirectory_0()) {
                } else {
                    $entryFile = \org\allbinary\logic\io\file\AbFile::createAbFile_1((\JR::s($path) . \JR::s($entryName)));
                    $stringBuffer->delete_2(0, $stringBuffer->length_0());
                    $stringBuffer->append_1('ZipEntry Name: ');
                    $stringBuffer->append_1($entryName);
                    $stringBuffer->append_1(' isFile: ');
                    $stringBuffer->appendboolean_1($entryFile->isFile_0());
                    $stringBuffer->append_1(' isDirectory: ');
                    $stringBuffer->appendboolean_1($entryFile->isDirectory_0());
                    $stringBuffer->append_1(' getParent: ');
                    $stringBuffer->append_1($entryFile->getParent_0());
                    $this->logUtil->putF_3($stringBuffer->toString_0(), $this, 'unzip');
                    $dataOutputStream = \org\allbinary\logic\io\DataOutputStreamFactory::getInstance_0()->getInstanceForAbFile_1($entryFile);
                    $fileUtil->write_3($inputStream, $dataOutputStream, $buffer);
                }
                $inputStream->closeEntry_0();
            }
        } finally {
            \org\allbinary\logic\io\StreamUtil::getInstance_0()->close_1($inputStream);
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_ZipFileUtil(): void {
    \org\allbinary\logic\io\file\zip\ZipFileUtil::jclinit();
}

