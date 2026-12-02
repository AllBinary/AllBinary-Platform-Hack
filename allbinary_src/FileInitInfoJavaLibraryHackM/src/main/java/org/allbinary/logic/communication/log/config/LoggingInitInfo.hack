// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\log\config;

class LoggingInitInfo extends \java\lang\Object_ {
    public static bool $jci_LoggingInitInfo = false;
    public static dynamic $INITFILENAME = 'logConfig.xml';
    public static dynamic $PACKAGE = null;
    public static dynamic $logConfigInfoList = null;
    public static bool $hasRead = false;

    public static function jclinit(): void {
        if (self::$jci_LoggingInitInfo) {
            return;
        }
        self::$jci_LoggingInitInfo = true;
        self::$PACKAGE = \org\allbinary\globals\PATH_GLOBALS::getInstance_0()->INIT_PATH;
    }

    public function initFields_LoggingInitInfo(): this {
        return $this;
    }
    public function jinit_LoggingInitInfo_0(): this {
        $this->jinit_Object_0();
        $this->initFields_LoggingInitInfo();
        return $this;
    }
    public static function getDoc_0(): dynamic {
        $path = (\JR::s(\org\allbinary\globals\URLGLOBALS::getWebappPath_0()) . \JR::s(self::$PACKAGE));
        $FILEABPATH = (new \org\allbinary\logic\io\path\AbPath())->jinit_AbPath_2($path, self::$INITFILENAME);
        $file = \org\allbinary\logic\io\file\AbFile::createAbFileFromAbPath_1($FILEABPATH);
        $document = \org\allbinary\data\tree\dom\document\DomDocumentHelper::create_1((new \org\allbinary\logic\io\AbFileLocalInputStream())->jinit_AbFileLocalInputStream_1($file));
        return $document;
    }
    public static function write_0(): void {
        try {
            self::$hasRead = false;
        } catch (\Throwable $jxN71324) {
            $jcN71324 = \JR::caught($jxN71324);
            if (($jcN71324 is \java\lang\Exception)) {
                $e = $jcN71324;
            throw \JR::t($e);
            } else {
                throw $jxN71324;
            }
        }
    }
    public static function read_0(): void {
        try {
            $document = \org\allbinary\logic\communication\log\config\LoggingInitInfo::getDoc_0();
            $logConfigsNodeList = $document->getElementsByTagName_1(\org\allbinary\logic\communication\log\config\LogConfigsData::getInstance_0()->NAME);
            $logConfigsNode = $logConfigsNodeList->item_1(0);
            $logConfigNodeVector = \org\allbinary\data\tree\dom\DomSearchHelper::getAllNodes_2(\org\allbinary\logic\communication\log\config\LogConfigData::getInstance_0()->NAME, $logConfigsNode->getChildNodes_0());
            self::$logConfigInfoList = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
            $size = $logConfigNodeVector->size_0();
            $i = 0;
            for (; ($i < $size); $i = \JR::i32($i + 1)) {
                $node = $logConfigNodeVector->get_1($i);
                $logConfigInfo = (new \org\allbinary\logic\communication\log\config\LogConfig())->jinit_LogConfig_1($node);
                self::$logConfigInfoList->add_1($logConfigInfo);
            }
        } catch (\Throwable $jxN71456) {
            $jcN71456 = \JR::caught($jxN71456);
            if (($jcN71456 is \java\lang\Exception)) {
                $e = $jcN71456;
            throw \JR::t($e);
            } else {
                throw $jxN71456;
            }
        }
    }
    public static function setHasRead_1(bool $value): void {
        self::$hasRead = $value;
    }
    public static function updateIfNeeded_0(): void {
        if ((!self::$hasRead)) {
            \org\allbinary\logic\communication\log\config\LoggingInitInfo::read_0();
            self::$hasRead = true;
            if ((self::$logConfigInfoList === null)) {
                throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('Read Failed'));
            }
        }
    }
    public function isValid_0(): bool {
        try {
            return true;
        } catch (\Throwable $jxN72418) {
            $jcN72418 = \JR::caught($jxN72418);
            if (($jcN72418 is \java\lang\Exception)) {
                $e = $jcN72418;
            return false;
            } else {
                throw $jxN72418;
            }
        }
    }
    public static function set_1(dynamic $logConfigInfoVector): void {
        self::$logConfigInfoList = $logConfigInfoVector;
    }
    public static function get_0(): dynamic {
        \org\allbinary\logic\communication\log\config\LoggingInitInfo::updateIfNeeded_0();
        return self::$logConfigInfoList;
    }
    public static function getTypeNameList_0(): dynamic {
        \org\allbinary\logic\communication\log\config\LoggingInitInfo::updateIfNeeded_0();
        $allLogTypeVector = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $size = self::$logConfigInfoList->size_0();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $logConfigInfo = self::$logConfigInfoList->objectArray->a[$index];
            $logTypeVector = $logConfigInfo->getTypeVector_0();
            if ($logConfigInfo->isEnabled_0()) {
                $allLogTypeVector->addAllList_1($logTypeVector);
            }
        }
        return $allLogTypeVector;
    }
    public static function getTypeList_0(): dynamic {
        \org\allbinary\logic\communication\log\config\LoggingInitInfo::updateIfNeeded_0();
        $allLogTypeVector = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $size = self::$logConfigInfoList->size_0();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $logConfigInfo = self::$logConfigInfoList->objectArray->a[$index];
            $logTypeVector = $logConfigInfo->getTypeVector_0();
            if ($logConfigInfo->isEnabled_0()) {
                $allLogTypeVector->addAllList_1($logTypeVector);
            }
        }
        return $allLogTypeVector;
    }
    public function getNumberOfLogConfigs_0(): int {
        return self::$logConfigInfoList->size_0();
    }
    public function toString_0(): dynamic {
        try {
            $document = \org\allbinary\logic\communication\log\config\LoggingInitInfo::getDoc_0();
            return \org\allbinary\data\tree\dom\document\XmlDocumentHelper::toString_1($document);
        } catch (\Throwable $jxN73612) {
            $jcN73612 = \JR::caught($jxN73612);
            if (($jcN73612 is \java\lang\Exception)) {
                $e = $jcN73612;
            return 'Error';
            } else {
                throw $jxN73612;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_LoggingInitInfo(): void {
    \org\allbinary\logic\communication\log\config\LoggingInitInfo::jclinit();
}

