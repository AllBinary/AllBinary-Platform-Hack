// Generated Code Do Not Modify
namespace org\allbinary\business\init;

class InitInfo extends \java\lang\Object_ {
    public dynamic $TESTING = null;
    public dynamic $MAINPATH = null;
    public dynamic $TESTHTMLPATH = null;
    public dynamic $testing = null;
    public dynamic $mainPath = null;
    public dynamic $testHtmlPath = null;
    public bool $hasRead = false;
    public static bool $jci_InitInfo = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_InitInfo) {
            return;
        }
        self::$jci_InitInfo = true;
        self::$instance = (new \org\allbinary\business\init\InitInfo())->jinit_InitInfo_0();
    }

    public function initFields_InitInfo(): this {
        $this->TESTING = 'TESTING';
        $this->MAINPATH = 'MAINPATH';
        $this->TESTHTMLPATH = 'TESTHTMLPATH';
        $this->testing = null;
        $this->mainPath = null;
        $this->testHtmlPath = null;
        $this->hasRead = false;
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_InitInfo_0(): this {
        $this->jinit_Object_0();
        $this->initFields_InitInfo();
        return $this;
    }
    public function set_0(): void {
        try {
            $initInfoEntity = (new \org\allbinary\business\init\InitInfoEntity())->jinit_InitInfoEntity_0();
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->PRELOADER)) {
                \org\allbinary\logic\communication\log\PreLogUtil::put_3('created entity', 'InitInfo', 'set()');
            }
            if ((!$initInfoEntity->is_0())) {
                if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->PRELOADER)) {
                    \org\allbinary\logic\communication\log\PreLogUtil::put_3('adding', 'InitInfo', 'set()');
                }
                $initInfoEntity->add_0();
            } else {
                if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->PRELOADER)) {
                    \org\allbinary\logic\communication\log\PreLogUtil::put_3('update', 'InitInfo', 'set()');
                }
                $initInfoEntity->update_0();
            }
            $this->hasRead = false;
        } catch (\Throwable $jxN71845) {
            $jcN71845 = \JR::caught($jxN71845);
            if (($jcN71845 is \java\lang\Exception)) {
                $e = $jcN71845;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->PRELOADERERROR)) {
                \org\allbinary\logic\communication\log\PreLogUtil::putOE_4('error', 'InitInfo', 'set()', $e);
            }
            } else {
                throw $jxN71845;
            }
        }
    }
    public function set_1(dynamic $hashMap): void {
        try {
            $this->testing = $hashMap->get_1($this->TESTING);
            $this->mainPath = (new \org\allbinary\logic\io\path\AbPath())->jinit_AbPath_2($hashMap->get_1($this->MAINPATH), \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING);
            $this->testHtmlPath = (new \org\allbinary\logic\io\path\AbPath())->jinit_AbPath_2($hashMap->get_1($this->TESTHTMLPATH), \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING);
        } catch (\Throwable $jxN72470) {
            $jcN72470 = \JR::caught($jxN72470);
            if (($jcN72470 is \java\lang\Exception)) {
                $e = $jcN72470;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->PRELOADERERROR)) {
                \org\allbinary\logic\communication\log\PreLogUtil::putOE_4('error', 'InitInfo', 'set()', $e);
            }
            } else {
                throw $jxN72470;
            }
        }
    }
    public function get_0(): void {
        try {
            $this->testing = null;
            $this->mainPath = null;
            $this->testHtmlPath = null;
            $initInfoEntity = (new \org\allbinary\business\init\InitInfoEntity())->jinit_InitInfoEntity_0();
            $initInfoEntity->get_0();
        } catch (\Throwable $jxN72931) {
            $jcN72931 = \JR::caught($jxN72931);
            if (($jcN72931 is \java\lang\Exception)) {
                $e = $jcN72931;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->PRELOADERERROR)) {
                \org\allbinary\logic\communication\log\PreLogUtil::putOE_4('error', 'InitInfo', 'set()', $e);
            }
            return;
            } else {
                throw $jxN72931;
            }
        }
    }
    public function setHasRead_1(bool $value): void {
        $this->hasRead = $value;
    }
    public function updateIfNeeded_0(): void {
        try {
            if ((!$this->hasRead)) {
                $this->hasRead = true;
                $this->get_0();
            }
        } catch (\Throwable $jxN73313) {
            $jcN73313 = \JR::caught($jxN73313);
            if (($jcN73313 is \java\lang\Exception)) {
                $e = $jcN73313;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->PRELOADERERROR)) {
                \org\allbinary\logic\communication\log\PreLogUtil::putOE_4('error', 'InitInfo', 'updateIfNeeded()', $e);
            }
            return;
            } else {
                throw $jxN73313;
            }
        }
    }
    public function isTesting_0(): bool {
        try {
            $this->updateIfNeeded_0();
            return \org\allbinary\logic\java\bool\BooleanUtil::getInstance_0()->getFromString_1($this->testing);
        } catch (\Throwable $jxN73559) {
            $jcN73559 = \JR::caught($jxN73559);
            if (($jcN73559 is \java\lang\Exception)) {
                $e = $jcN73559;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->PRELOADERERROR)) {
                \org\allbinary\logic\communication\log\PreLogUtil::putOE_4('error', 'InitInfo', 'updateIfNeeded()', $e);
            }
            return false;
            } else {
                throw $jxN73559;
            }
        }
    }
    public function getTesting_0(): dynamic {
        $this->updateIfNeeded_0();
        return $this->testing;
    }
    public function getTestHtmlPath_0(): dynamic {
        $this->updateIfNeeded_0();
        if (($this->testHtmlPath !== null)) {
            return $this->testHtmlPath->toString_0();
        } else {
            return null;
        }
    }
    public function getMainPath_0(): dynamic {
        $this->updateIfNeeded_0();
        if (($this->mainPath !== null)) {
            return $this->mainPath->toString_0();
        } else {
            return null;
        }
    }
    public function setTesting_1(dynamic $value): void {
        $this->testing = $value;
    }
    public function setTestHtmlPath_1(dynamic $value): void {
        $this->testHtmlPath = $value;
    }
    public function setMainPath_1(dynamic $value): void {
        $this->mainPath = $value;
    }
    public function isMainPathValid_1(dynamic $abPath): bool {
        return true;
    }
    public function isTestHtmlPathValid_1(dynamic $abPath): bool {
        return true;
    }
    public function isTestingValid_1(dynamic $testing): bool {
        return \org\allbinary\logic\java\bool\BooleanUtil::getInstance_0()->isStringBoolean_1($testing);
    }
    public function toHashMap_0(): dynamic {
        $hashMap = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
        $hashMap->put_2($this->TESTING, $this->getTesting_0());
        $hashMap->put_2($this->MAINPATH, $this->getMainPath_0());
        $hashMap->put_2($this->TESTHTMLPATH, $this->getTestHtmlPath_0());
        return $hashMap;
    }
}

<<__DynamicallyCallable>>
function jclinit_InitInfo(): void {
    \org\allbinary\business\init\InitInfo::jclinit();
}

