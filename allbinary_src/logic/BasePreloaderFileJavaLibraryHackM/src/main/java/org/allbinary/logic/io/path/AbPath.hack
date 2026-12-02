// Generated Code Do Not Modify
namespace org\allbinary\logic\io\path;

class AbPath extends \java\lang\Object_ {
    public dynamic $commonSeps = null;
    public dynamic $abPathData = null;
    public dynamic $abPathUtil = null;
    public dynamic $EMPTY_STRING = null;
    public dynamic $schema = null;
    public dynamic $path = null;
    public dynamic $nameP = null;
    public bool $hasSchemaP = false;
    public int $numberOfSeps = 0;
    public static bool $jci_AbPath = false;
    public static dynamic $NETWORK_SEP = ':/';

    public static function jclinit(): void {
        if (self::$jci_AbPath) {
            return;
        }
        self::$jci_AbPath = true;
    }

    public function initFields_AbPath(): this {
        $this->commonSeps = \org\allbinary\string\CommonSeps::getInstance_0();
        $this->abPathData = \org\allbinary\logic\io\path\AbPathData::getInstance_0();
        $this->abPathUtil = \org\allbinary\logic\io\path\PathUtil::getInstance_0();
        $this->EMPTY_STRING = \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
        $this->schema = $this->EMPTY_STRING;
        $this->path = $this->EMPTY_STRING;
        $this->nameP = $this->EMPTY_STRING;
        $this->hasSchemaP = false;
        $this->numberOfSeps = 0;
        return $this;
    }
    public static function createAbPath_0(): dynamic {
        try {
            $EMPTY_STRING = \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
            return (new \org\allbinary\logic\io\path\AbPath())->jinit_AbPath_2($EMPTY_STRING, $EMPTY_STRING);
        } catch (\Throwable $jxN67004) {
            $jcN67004 = \JR::caught($jxN67004);
            if (($jcN67004 is \java\lang\Exception)) {
                $ex = $jcN67004;
            throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
            } else {
                throw $jxN67004;
            }
        }
    }
    public function jinit_AbPath_2(dynamic $aPath, dynamic $name): this {
        $this->jinit_Object_0();
        $this->initFields_AbPath();
        $stringValidationUtil = \org\allbinary\logic\string\StringValidationUtil::getInstance_0();
        if ((!$stringValidationUtil->isEmpty_1($aPath))) {
            $this->schema = $this->getSchema_1($aPath);
            $this->nameP = $name;
            $this->path = $this->abPathUtil->adjustEnd_1($this->abPathUtil->adjust_1($this->getPathFromPath_1($aPath)));
        } else {
            $this->init_0();
            if ((!$stringValidationUtil->isEmpty_1($name))) {
                $this->nameP = $name;
            }
        }
        return $this;
    }
    public function init_0(): void {
        $this->schema = $this->EMPTY_STRING;
        $this->setPath_1($this->abPathData->SEPARATOR);
        $this->nameP = $this->EMPTY_STRING;
    }
    public function getSchema_1(dynamic $aPath): dynamic {
        $beginIndex = \JS::indexOf_1($aPath, $this->commonSeps->COLON);
        if (($beginIndex >= 0)) {
            $this->hasSchemaP = true;
            return \JS::substring_2($aPath, 0, $beginIndex);
        }
        $this->hasSchemaP = false;
        return $this->EMPTY_STRING;
    }
    public function hasSchema_0(): bool {
        return $this->hasSchemaP;
    }
    public function getPathFromPath_1(dynamic $aPath): dynamic {
        $filePathData = \org\allbinary\logic\io\file\FilePathData::getInstance_0();
        $tempPath = $aPath;
        if ((!$this->hasSchema_0())) {
            $tempPath = $this->abPathUtil->adjustStart_1($tempPath);
        } else {
            $beginIndex = \JS::indexOf_1($tempPath, $this->commonSeps->COLON);
            if (($beginIndex >= 0)) {
                $beginIndex = \JR::i32($beginIndex + 1);
                while (((\JS::charAt_1($tempPath, $beginIndex) == $this->abPathData->SEPARATORCHAR) || (\JS::charAt_1($tempPath, $beginIndex) == $filePathData->SEPARATORCHAR))) {
                    $beginIndex = \JR::i32($beginIndex + 1);
                    $this->numberOfSeps = \JR::i32($this->numberOfSeps + 1);
                    if (($this->numberOfSeps > 2)) {
                        throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('Should Not Have More Than Two Seps'));
                    }
                }
                $tempPath = \JS::substring_2($tempPath, $beginIndex, \JS::length_0($tempPath));
            }
        }
        return $tempPath;
    }
    public function setName_1(dynamic $name): void {
        $this->nameP = $name;
    }
    public function getName_0(): dynamic {
        return $this->nameP;
    }
    public function toString_0(): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        if ($this->hasSchema_0()) {
            $stringBuffer->append_1($this->schema);
            $stringBuffer->append_1(self::$NETWORK_SEP);
        }
        $stringBuffer->append_1($this->getPath_0());
        $stringBuffer->append_1($this->nameP);
        return $stringBuffer->toString_0();
    }
    public function toFileSystemString_0(): dynamic {
        if ($this->hasSchema_0()) {
            $filePathData = \org\allbinary\logic\io\file\FilePathData::getInstance_0();
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            $stringBuffer->append_1($this->schema);
            $stringBuffer->append_1($this->commonSeps->COLON);
            $stringBuffer->append_1($filePathData->PATH_START);
            $stringBuffer->append_1(\org\allbinary\logic\io\file\FilePathUtil::adjust_1($this->getPath_0()));
            $stringBuffer->append_1($this->nameP);
            return $stringBuffer->toString_0();
        } else {
            return (\JR::s(\org\allbinary\logic\io\file\FilePathUtil::adjust_1($this->getPath_0())) . \JR::s($this->nameP));
        }
    }
    public function getPath_0(): dynamic {
        return $this->path;
    }
    public function setPath_1(dynamic $path): void {
        $this->path = $path;
    }
}

<<__DynamicallyCallable>>
function jclinit_AbPath(): void {
    \org\allbinary\logic\io\path\AbPath::jclinit();
}

