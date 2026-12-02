// Generated Code Do Not Modify
namespace org\allbinary\logic\io;

class SmallInsert extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $fileName = null;
    public dynamic $string = null;
    public static bool $jci_SmallInsert = false;

    public static function jclinit(): void {
        if (self::$jci_SmallInsert) {
            return;
        }
        self::$jci_SmallInsert = true;
    }

    public function initFields_SmallInsert(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        return $this;
    }
    public function jinit_SmallInsert_1(dynamic $fileName): this {
        $this->jinit_Object_0();
        $this->initFields_SmallInsert();
        $this->fileName = $fileName;
        $this->string = \org\allbinary\logic\io\file\AbFileSystem::getInstance_0()->readAsString_1($fileName);
        return $this;
    }
    public function atBeginning_1(dynamic $text): bool {
        try {
            $idFile = (new \java\io\FileOutputStream())->jinit_FileOutputStream_1($this->fileName);
            $idOutData = (new \java\io\DataOutputStream())->jinit_DataOutputStream_1($idFile);
            $idOutData->writeBytes_1((\JR::s($text) . \JR::s($this->string)));
            return true;
        } catch (\Throwable $jxN69214) {
            $jcN69214 = \JR::caught($jxN69214);
            if (($jcN69214 is \java\lang\Exception)) {
                $e = $jcN69214;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->IDLOGGING)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'insertAtBeginning', $e);
            }
            return false;
            } else {
                throw $jxN69214;
            }
        }
    }
    public function after_2(dynamic $text, dynamic $after): bool {
        try {
            $index = \JS::indexOf_1($this->string, $after);
            if (($index < 0)) {
                \java\lang\System::$out->println_1(((('No such start: ' . \JR::s($after)) . ' in: ') . \JR::s($this->string)));
                return false;
            }
            $index = \JR::i32($index + \JS::length_0($after));
            $start = \JS::substring_2($this->string, 0, $index);
            $end = \JS::substring_2($this->string, \JR::i32($index + 1), \JS::length_0($this->string));
            $idFile = (new \java\io\FileOutputStream())->jinit_FileOutputStream_1($this->fileName);
            $idOutData = (new \java\io\DataOutputStream())->jinit_DataOutputStream_1($idFile);
            $idOutData->writeBytes_1(((\JR::s($start) . \JR::s($text)) . \JR::s($end)));
            $idOutData->close_0();
            $idFile->close_0();
            return true;
        } catch (\Throwable $jxN69595) {
            $jcN69595 = \JR::caught($jxN69595);
            if (($jcN69595 is \java\lang\Exception)) {
                $e = $jcN69595;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->IDLOGGING)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'after', $e);
            }
            return false;
            } else {
                throw $jxN69595;
            }
        }
    }
    public function atEnd_1(dynamic $text): bool {
        try {
            $idFile = (new \java\io\FileOutputStream())->jinit_FileOutputStream_1($this->fileName);
            $idOutData = (new \java\io\DataOutputStream())->jinit_DataOutputStream_1($idFile);
            $idOutData->writeBytes_1((\JR::s($this->string) . \JR::s($text)));
            return true;
        } catch (\Throwable $jxN70397) {
            $jcN70397 = \JR::caught($jxN70397);
            if (($jcN70397 is \java\lang\Exception)) {
                $e = $jcN70397;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->IDLOGGING)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'insertAtEnd', $e);
            }
            return false;
            } else {
                throw $jxN70397;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_SmallInsert(): void {
    \org\allbinary\logic\io\SmallInsert::jclinit();
}

