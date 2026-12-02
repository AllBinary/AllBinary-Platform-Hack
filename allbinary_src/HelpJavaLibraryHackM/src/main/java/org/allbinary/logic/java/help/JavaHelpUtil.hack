// Generated Code Do Not Modify
namespace org\allbinary\logic\java\help;

class JavaHelpUtil extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $point = null;
    public dynamic $dimension = null;
    public dynamic $contextSensitiveHelpActionEvent = null;
    public dynamic $commonStrings = null;
    public static bool $jci_JavaHelpUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_JavaHelpUtil) {
            return;
        }
        self::$jci_JavaHelpUtil = true;
        self::$instance = (new \org\allbinary\logic\java\help\JavaHelpUtil())->jinit_JavaHelpUtil_0();
    }

    public function initFields_JavaHelpUtil(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->point = (new \org\allbinary\logic\java\help\Point())->jinit_Point_2(0, 0);
        $this->dimension = (new \org\allbinary\logic\java\help\Dimension())->jinit_Dimension_2(640, 480);
        $this->contextSensitiveHelpActionEvent = (new \java\awt\event\ActionEvent())->jinit_ActionEvent_3((new \org\allbinary\logic\java\help\JLabel())->jinit_JLabel_0(), \java\awt\event\ActionEvent::$ACTION_FIRST, null);
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_JavaHelpUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_JavaHelpUtil();
        return $this;
    }
    public function getHelpSet_1_String(dynamic $filePath): dynamic {
        try {
            $helpSetURI = (new \java\io\File())->jinit_File_1($filePath)->toURI_0();
            $helpSetURL = $helpSetURI->toURL_0();
            return $this->getHelpSet_1($helpSetURL);
        } catch (\Throwable $jxN69040) {
            $jcN69040 = \JR::caught($jxN69040);
            if (($jcN69040 is \java\lang\Exception)) {
                $e = $jcN69040;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this->getInstance_0(), 'set', $e);
            return null;
            } else {
                throw $jxN69040;
            }
        }
    }
    public function getHelpSet_1_URL(dynamic $url): dynamic {
        try {
            return (new \javax\help\HelpSet())->jinit_HelpSet_2(null, $url);
        } catch (\Throwable $jxN69332) {
            $jcN69332 = \JR::caught($jxN69332);
            if (($jcN69332 is \java\lang\Exception)) {
                $e = $jcN69332;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this->getInstance_0(), 'set', $e);
            return null;
            } else {
                throw $jxN69332;
            }
        }
    }
    public function show_1(dynamic $helpSet): void {
        try {
            $helpBroker = $helpSet->createHelpBroker_0();
            $helpBroker->setLocation_1($this->point);
            $helpBroker->setSize_1($this->dimension);
            (new \org\allbinary\logic\java\help\CSH_DisplayHelpFromSource())->jinit_CSH_DisplayHelpFromSource_1($helpBroker)->actionPerformed_1($this->contextSensitiveHelpActionEvent);
            $this->logUtil->putF_3('CSH Action', $this->getInstance_0(), 'show');
        } catch (\Throwable $jxN69527) {
            $jcN69527 = \JR::caught($jxN69527);
            if (($jcN69527 is \java\lang\Exception)) {
                $e = $jcN69527;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this->getInstance_0(), 'show', $e);
            } else {
                throw $jxN69527;
            }
        }
    }
    public static function main_1(dynamic $args): void {
        try {
            $javaHelpUtil = \org\allbinary\logic\java\help\JavaHelpUtil::getInstance_0();
            $javaHelpUtil->show_1($javaHelpUtil->getHelpSet_1('G:/mnt/bc/mydev/working/automation/InputAutomationJavaApplication/AllBinaryInputAutomationHelp/AllBinaryInputAutomation.hs'));
        } catch (\Throwable $jxN69882) {
            $jcN69882 = \JR::caught($jxN69882);
            if (($jcN69882 is \java\lang\Exception)) {
                $e = $jcN69882;
            } else {
                throw $jxN69882;
            }
        }
    }
    public function getHelpSet_1(dynamic $a1): dynamic {
        if (\JR::isStr($a1)) {
            return $this->getHelpSet_1_String($a1);
        }
        if (\JR::isA($a1, 'URL')) {
            return $this->getHelpSet_1_URL($a1);
        }
        return $this->getHelpSet_1_String($a1);
    }
}

<<__DynamicallyCallable>>
function jclinit_JavaHelpUtil(): void {
    \org\allbinary\logic\java\help\JavaHelpUtil::jclinit();
}

