// Generated Code Do Not Modify
namespace org\allbinary\media\image;

class ImagePersistanceUtil extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public static bool $jci_ImagePersistanceUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_ImagePersistanceUtil) {
            return;
        }
        self::$jci_ImagePersistanceUtil = true;
        self::$instance = (new \org\allbinary\media\image\ImagePersistanceUtil())->jinit_ImagePersistanceUtil_0();
    }

    public function initFields_ImagePersistanceUtil(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        return $this;
    }

    public function jinit_ImagePersistanceUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ImagePersistanceUtil();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function saveWithBatik_2(dynamic $file, dynamic $bufferedImage): void {
        $batikPNGImageWriter = (new \org\apache\batik\ext\awt\image\codec\png\PNGImageWriter())->jinit_PNGImageWriter_0();
        $fileOutputStream = \org\allbinary\logic\io\AbFileOutputStream::createFromAbFile_1($file);
        try {
            $batikPNGImageWriter->writeImage_2($bufferedImage, $fileOutputStream);
        } finally {
            $fileOutputStream->flush_0();
            \org\allbinary\logic\io\StreamUtil::getInstance_0()->close_1($fileOutputStream);
        }
        $this->logUtil->putF_3(('Wrote Image: ' . \JR::s($file->getAbsolutePath_0())), $this, $this->commonStrings->SAVE);
    }
    public function saveWithImageIO_2_String_BufferedImage(dynamic $filePath, dynamic $bufferedImage): void {
        $this->saveWithImageIO_2((new \java\io\File())->jinit_File_1($filePath), $bufferedImage);
    }
    public function saveWithImageIO_2_File_BufferedImage(dynamic $file, dynamic $bufferedImage): void {
        $writer = \JR::nul();
        $ios = \JR::nul();
        try {
            $iter = \javax\imageio\ImageIO::getImageWritersByFormatName_1('jpeg');
            if ((!$iter->hasNext_0())) {
                $this->logUtil->putF_3('Unable to save image to jpeg file type.', $this, $this->commonStrings->SAVE);
                return;
            }
            $writer = $iter->next_0();
            $ios = \javax\imageio\ImageIO::createImageOutputStream_1($file);
            $writer->setOutput_1($ios);
            $iwp = $writer->getDefaultWriteParam_0();
            $iwp->setCompressionMode_1(\javax\imageio\ImageWriteParam::$MODE_EXPLICIT);
            $iwp->setCompressionQuality_1(\JR::f32(0.95));
            $writer->write_3(null, (new \javax\imageio\IIOImage())->jinit_IIOImage_3($bufferedImage, null, null), $iwp);
            $this->logUtil->putF_3(('Wrote Image: ' . \JR::s($file->getAbsolutePath_0())), $this, $this->commonStrings->SAVE);
        } catch (\Throwable $jxN69845) {
            $jcN69845 = \JR::caught($jxN69845);
            if (($jcN69845 is \java\lang\Exception)) {
                $e = $jcN69845;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->SAVE, $e);
            } else {
                throw $jxN69845;
            }
        } finally {
            try {
                if (($ios !== null)) {
                    $ios->flush_0();
                    try {
                        if (($ios !== null)) {
                            $this->logUtil->putF_3($ios->toString_0(), $ios, $this->commonStrings->CLOSE);
                            $ios->close_0();
                        }
                    } catch (\Throwable $jxN69905) {
                        $jcN69905 = \JR::caught($jxN69905);
                        if (($jcN69905 is \java\lang\Exception)) {
                            $e = $jcN69905;
                        $this->logUtil->put_4($this->commonStrings->EXCEPTION, $ios, $this->commonStrings->CLOSE, $e);
                        } else {
                            throw $jxN69905;
                        }
                    }
                }
                if (($writer !== null)) {
                    $writer->dispose_0();
                }
            } catch (\Throwable $jxN69853) {
                $jcN69853 = \JR::caught($jxN69853);
                if (($jcN69853 is \java\io\IOException)) {
                    $e2 = $jcN69853;
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->SAVE, $e2);
                } else {
                    throw $jxN69853;
                }
            }
        }
    }
    public function saveWithImageIO_2(dynamic $a1, dynamic $a2): void {
        if ((\JR::isStr($a1) || $a1 === null) && (\JR::isA($a2, 'BufferedImage') || $a2 === null)) {
            $this->saveWithImageIO_2_String_BufferedImage($a1, $a2); return;
        }
        if ((\JR::isA($a1, 'File') || $a1 === null) && (\JR::isA($a2, 'BufferedImage') || $a2 === null)) {
            $this->saveWithImageIO_2_File_BufferedImage($a1, $a2); return;
        }
        $this->saveWithImageIO_2_String_BufferedImage($a1, $a2); return;
    }
}

<<__DynamicallyCallable>>
function jclinit_ImagePersistanceUtil(): void {
    \org\allbinary\media\image\ImagePersistanceUtil::jclinit();
}

