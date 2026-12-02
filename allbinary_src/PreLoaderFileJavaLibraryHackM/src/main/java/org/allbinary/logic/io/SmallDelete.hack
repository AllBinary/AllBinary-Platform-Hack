// Generated Code Do Not Modify
namespace org\allbinary\logic\io;

class SmallDelete extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $fileName = null;
    public dynamic $string = null;
    public static bool $jci_SmallDelete = false;

    public static function jclinit(): void {
        if (self::$jci_SmallDelete) {
            return;
        }
        self::$jci_SmallDelete = true;
    }

    public function initFields_SmallDelete(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        return $this;
    }
    public function jinit_SmallDelete_1(dynamic $fileName): this {
        $this->jinit_Object_0();
        $this->initFields_SmallDelete();
        $this->fileName = $fileName;
        $this->string = \org\allbinary\logic\io\file\AbFileSystem::getInstance_0()->readAsString_1($fileName);
        return $this;
    }
    public function deleteAtStart_2(dynamic $start, dynamic $end): bool {
        try {
            $beginIndex = 0;
            $endIndex = 0;
            $beginIndex = \JS::indexOf_1($this->string, $start);
            $endIndex = \JS::indexOf_1($this->string, $end);
            if (((((($endIndex > $beginIndex) && ($beginIndex >= 0)) && ($endIndex >= 0)) && ($beginIndex < 10)) && ($endIndex < 525))) {
                $text = \JS::substring_2($this->string, $endIndex, \JS::length_0($this->string));
                $idFile = (new \java\io\FileOutputStream())->jinit_FileOutputStream_1($this->fileName);
                $idOutData = (new \java\io\DataOutputStream())->jinit_DataOutputStream_1($idFile);
                $idOutData->writeBytes_1($text);
                return true;
            }
            return false;
        } catch (\Throwable $jxN68990) {
            $jcN68990 = \JR::caught($jxN68990);
            if (($jcN68990 is \java\lang\Exception)) {
                $e = $jcN68990;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->IDLOGGING)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'deleteAtStart', $e);
            }
            return false;
            } else {
                throw $jxN68990;
            }
        }
    }
    public function deleteBetween_3(dynamic $start, dynamic $end, dynamic $newText): bool {
        try {
            $beginIndex = 0;
            $endIndex = 0;
            $beginIndex = \JS::indexOf_1($this->string, $start);
            $endIndex = \JS::indexOf_1($this->string, $end);
            if (((((($endIndex > $beginIndex) && ($beginIndex >= 0)) && ($endIndex >= 0)) && ($beginIndex < 50)) && ($endIndex < 425))) {
                $newStart = \JS::substring_2($this->string, 0, $beginIndex);
                $text = \JS::substring_2($this->string, \JR::i32($endIndex + \JS::length_0($end)), \JS::length_0($this->string));
                $idFile = (new \java\io\FileOutputStream())->jinit_FileOutputStream_1($this->fileName);
                $idOutData = (new \java\io\DataOutputStream())->jinit_DataOutputStream_1($idFile);
                $idOutData->writeBytes_1(((\JR::s($newStart) . \JR::s($newText)) . \JR::s($text)));
                return true;
            }
            return false;
        } catch (\Throwable $jxN69716) {
            $jcN69716 = \JR::caught($jxN69716);
            if (($jcN69716 is \java\lang\Exception)) {
                $e = $jcN69716;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->IDLOGGING)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'deleteAtStart', $e);
            }
            return false;
            } else {
                throw $jxN69716;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_SmallDelete(): void {
    \org\allbinary\logic\io\SmallDelete::jclinit();
}

