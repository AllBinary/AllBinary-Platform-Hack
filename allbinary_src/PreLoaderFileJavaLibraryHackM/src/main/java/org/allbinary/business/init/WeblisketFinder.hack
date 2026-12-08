// Generated Code Do Not Modify
namespace org\allbinary\business\init;

class WeblisketFinder extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $subDirectory = null;
    public static bool $jci_WeblisketFinder = false;
    public static dynamic $instance = null;
    public static dynamic $KEY = 'installerdata.dat';

    public static function jclinit(): void {
        if (self::$jci_WeblisketFinder) {
            return;
        }
        self::$jci_WeblisketFinder = true;
        self::$instance = (new \org\allbinary\business\init\WeblisketFinder())->jinit_WeblisketFinder_0();
    }

    public function initFields_WeblisketFinder(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->subDirectory = \org\allbinary\logic\io\file\directory\SubDirectory::getInstance_0();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_WeblisketFinder_0(): this {
        $this->jinit_Object_0();
        $this->initFields_WeblisketFinder();
        return $this;
    }
    public function findAll_1(dynamic $path): dynamic {
        try {
            $this->logUtil->putF_3($this->commonStrings->START, $this, 'findAll');
            return $this->subDirectory->search_2(self::$KEY, \org\allbinary\logic\io\file\AbFile::createAbFile_1($path));
        } catch (\Throwable $jxN70410) {
            $jcN70410 = \JR::caught($jxN70410);
            if (($jcN70410 is \java\lang\Exception)) {
                $e = $jcN70410;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'findAll', $e);
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->PRELOADERERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'findAll', $e);
            }
            return null;
            } else {
                throw $jxN70410;
            }
        }
    }
    public function getInstallationPath_1(dynamic $file): dynamic {
        try {
            $filePath = $file->getPath_0();
            $end = \JS::indexOf_1($filePath, self::$KEY);
            if (($end < 0)) {
                return null;
            }
            return \JS::substring_2($filePath, 0, $end);
        } catch (\Throwable $jxN70821) {
            $jcN70821 = \JR::caught($jxN70821);
            if (($jcN70821 is \java\lang\Exception)) {
                $e = $jcN70821;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->PRELOADERERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'getInstallationPath', $e);
            }
            return null;
            } else {
                throw $jxN70821;
            }
        }
    }
    public static function main_1(dynamic $args): void {
        $stringUtil = \org\allbinary\logic\string\StringUtil::getInstance_0();
        $vector = \org\allbinary\business\init\WeblisketFinder::getInstance_0()->findAll_1($stringUtil->EMPTY_STRING);
        \java\lang\System::$out->println_1($vector->size_0());
    }
}

<<__DynamicallyCallable>>
function jclinit_WeblisketFinder(): void {
    \org\allbinary\business\init\WeblisketFinder::jclinit();
}

