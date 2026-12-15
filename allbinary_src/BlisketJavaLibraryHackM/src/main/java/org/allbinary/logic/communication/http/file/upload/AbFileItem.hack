// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\http\file\upload;

class AbFileItem extends \java\lang\Object_ implements \org\apache\commons\fileupload\FileItem {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $name = null;
    public dynamic $fieldName = null;
    public dynamic $byteArray = null;
    public static bool $jci_AbFileItem = false;

    public static function jclinit(): void {
        if (self::$jci_AbFileItem) {
            return;
        }
        self::$jci_AbFileItem = true;
    }

    public function initFields_AbFileItem(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        return $this;
    }
    public function jinit_AbFileItem_3(dynamic $name, dynamic $fieldName, dynamic $byteArray): this {
        $this->jinit_Object_0();
        $this->initFields_AbFileItem();
        $this->name = $name;
        $this->fieldName = $fieldName;
        $this->byteArray = $byteArray;
        return $this;
    }
    public function getInputStream_0(): dynamic {
        throw \JR::t((new \java\io\IOException())->jinit_IOException_1($this->commonStrings->NOT_IMPLEMENTED));
    }
    public function getContentType_0(): dynamic {
        return null;
    }
    public function getName_0(): dynamic {
        return $this->name;
    }
    public function isInMemory_0(): bool {
        return true;
    }
    public function getSize_0(): int {
        return \JR::alen($this->byteArray);
    }
    public function get_0(): dynamic {
        return $this->byteArray;
    }
    public function getString_1(dynamic $encoding): dynamic {
        return \JR::newString($this->byteArray, $encoding);
    }
    public function getString_0(): dynamic {
        try {
            return \org\apache\commons\fileupload\FileItemUtil::getInstance_0()->getString_1($this->byteArray);
        } catch (\Throwable $jxN72108) {
            $jcN72108 = \JR::caught($jxN72108);
            if (($jcN72108 is \java\lang\Exception)) {
                $e = $jcN72108;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->HTTPERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'getString', $e);
            }
            return \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
            } else {
                throw $jxN72108;
            }
        }
    }
    public function write_1_File(dynamic $file): void {
        throw \JR::t((new \java\lang\Exception())->jinit_Exception_1($this->commonStrings->NOT_IMPLEMENTED));
    }
    public function write_1_AbFile(dynamic $file): void {
        throw \JR::t((new \java\lang\Exception())->jinit_Exception_1($this->commonStrings->NOT_IMPLEMENTED));
    }
    public function delete_0(): void {
        \org\allbinary\logic\communication\log\ForcedLogUtil::log_2($this->commonStrings->NOT_IMPLEMENTED, 'delete()');
    }
    public function getFieldName_0(): dynamic {
        return $this->fieldName;
    }
    public function setFieldName_1(dynamic $name): void {
        $this->fieldName = $name;
    }
    public function isFormField_0(): bool {
        if (\org\allbinary\logic\string\StringValidationUtil::getInstance_0()->isEmpty_1($this->fieldName)) {
            return false;
        } else {
            return true;
        }
    }
    public function setFormField_1(bool $state): void {
    }
    public function getOutputStream_0(): dynamic {
        throw \JR::t((new \java\io\IOException())->jinit_IOException_1($this->commonStrings->NOT_IMPLEMENTED));
    }
    public function getHeaders_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_1($this->commonStrings->NOT_IMPLEMENTED));
    }
    public function setHeaders_1(dynamic $fih): void {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_1($this->commonStrings->NOT_IMPLEMENTED));
    }
    public function write_1(dynamic $a1): void {
        if ((\JR::isA($a1, 'File') || $a1 === null)) {
            $this->write_1_File($a1); return;
        }
        if ((\JR::isA($a1, 'AbFile') || $a1 === null)) {
            $this->write_1_AbFile($a1); return;
        }
        $this->write_1_File($a1); return;
    }
}

<<__DynamicallyCallable>>
function jclinit_AbFileItem(): void {
    \org\allbinary\logic\communication\http\file\upload\AbFileItem::jclinit();
}

