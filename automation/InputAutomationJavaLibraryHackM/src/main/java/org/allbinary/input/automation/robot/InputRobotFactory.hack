// Generated Code Do Not Modify
namespace org\allbinary\input\automation\robot;

class InputRobotFactory extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $hashtable = null;
    public dynamic $helpSetListenerInterface = null;
    public static bool $jci_InputRobotFactory = false;
    public static dynamic $inputRobotFactory = null;

    public static function jclinit(): void {
        if (self::$jci_InputRobotFactory) {
            return;
        }
        self::$jci_InputRobotFactory = true;
        self::$inputRobotFactory = (new \org\allbinary\input\automation\robot\InputRobotFactory())->jinit_InputRobotFactory_0();
    }

    public function initFields_InputRobotFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->hashtable = \org\allbinary\logic\StdUtil::getInstance_0()->createHashtable_0();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$inputRobotFactory;
    }
    public function jinit_InputRobotFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_InputRobotFactory();
        try {
            $graphenv = \java\awt\GraphicsEnvironment::getLocalGraphicsEnvironment_0();
            $screens = $graphenv->getScreenDevices_0();
            $inputRobotInterface = \JR::nul();
            $i = 0;
            for (; ($i < \JR::alen($screens)); $i = \JR::i32($i + 1)) {
                $inputRobotInterface = (new \org\allbinary\input\automation\robot\InputRobot())->jinit_InputRobot_1($screens->a[$i]);
                $this->logUtil->putF_3(('Adding Robot: ' . \JR::s($inputRobotInterface->getName_0())), $this, 'getRobots');
                $this->get_0()->put_2($inputRobotInterface->getName_0(), $inputRobotInterface);
            }
            $this->logUtil->putF_3(('Number Of Robots: ' . ($this->hashtable->size_0())), $this, 'getRobots');
        } catch (\Throwable $jxN70268) {
            $jcN70268 = \JR::caught($jxN70268);
            if (($jcN70268 is \java\lang\Exception)) {
                $e = $jcN70268;
            $this->logUtil->putF_3($this->commonStrings->EXCEPTION, $this, $this->commonStrings->CONSTRUCTOR);
            } else {
                throw $jxN70268;
            }
        }
        return $this;
    }
    public function addListener_1(dynamic $helpSetListenerInterface): void {
        $this->helpSetListenerInterface = $helpSetListenerInterface;
    }
    public function add_1(dynamic $inputRobotInterface): void {
        $this->logUtil->putF_3(('Adding InputRobotInterface: ' . \JR::s($inputRobotInterface->getName_0())), $this, 'add');
        $this->get_0()->put_2($inputRobotInterface->getName_0(), $inputRobotInterface);
        $helpSet = $inputRobotInterface->getHelpSet_0();
        if (($this->helpSetListenerInterface !== null)) {
            if (($helpSet !== null)) {
                if ((!\org\allbinary\logic\java\help\JavaHelpSetNotifier::isNotified_1($helpSet))) {
                    $helpSetEvent = (new \javax\help\event\HelpSetEvent())->jinit_HelpSetEvent_3($this, $helpSet, \javax\help\event\HelpSetEvent::$HELPSET_ADDED);
                    $this->helpSetListenerInterface->helpSetAdded_1($helpSetEvent);
                }
            } else {
                $this->logUtil->putF_3(('Null HelpSet For: ' . \JR::s($inputRobotInterface->getName_0())), $this, 'add');
            }
        } else {
            $this->logUtil->putF_3('No HelpSet Listener', $this, 'add');
        }
    }
    public function loadLibraries_0(): void {
        $set = $this->get_0()->keySet_0();
        $this->logUtil->putF_3('Loading Libraries', $this, 'loadLibraries');
        $nameArray = $set->toArray_0();
        $size = \JR::alen($nameArray);
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $inputRobotInterface = \org\allbinary\input\automation\robot\InputRobotFactory::getInstance_0()->get_1($nameArray->a[$index]);
            \org\allbinary\input\automation\robot\InputRobotFactory::loadLibrary_1($inputRobotInterface);
        }
    }
    public static function loadLibraries_1(dynamic $collection): void {
        $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $logUtil->putF_3('Loading Libraries', 'InputRobotFactory', 'loadLibraries');
        $iterator = $collection->iterator_0();
        while ($iterator->hasNext_0()) {
            \org\allbinary\input\automation\robot\InputRobotFactory::loadLibrary_1($iterator->next_0());
        }
    }
    public static function loadLibrary_1(dynamic $inputRobotInterface): void {
        $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        if (\org\allbinary\logic\java\anyType\InterfaceUtil::isImplemented_2(\JR::classOf('\org\allbinary\logic\system\loader\SecuredNativeLibraryInterface'), $inputRobotInterface)) {
            $logUtil->putF_3(('Loading Library: ' . \JR::s($inputRobotInterface->getName_0())), 'InputRobotFactory', 'loadLibraries');
            $securedNativeLibraryInterface = $inputRobotInterface;
            $securedNativeLibraryInterface->load_0();
        }
    }
    public function unloadLibraries_0(): void {
        $this->logUtil->putF_3('Unloading Libraries', $this, 'unloadLibraries');
        $set = $this->get_0()->keySet_0();
        $inputRobotInterface = \JR::nul();
        $inputRobotArray = $set->toArray_0();
        $size = \JR::alen($inputRobotArray);
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $inputRobotInterface = $this->get_1($inputRobotArray->a[$index]);
            if (\org\allbinary\logic\java\anyType\InterfaceUtil::isImplemented_2(\JR::classOf('\org\allbinary\logic\system\loader\SecuredNativeLibraryInterface'), $inputRobotInterface)) {
                $this->logUtil->putF_3(('Unloading Library: ' . \JR::s($inputRobotInterface->getName_0())), $this, 'unloadLibraries');
                $securedNativeLibraryInterface = $inputRobotInterface;
                $securedNativeLibraryInterface->unload_0();
            }
        }
    }
    public function get_0(): dynamic {
        return $this->hashtable;
    }
    public function get_1(dynamic $name): dynamic {
        $this->logUtil->putF_3(('Getting Robot: ' . \JR::s($name)), $this, 'getRobots');
        return $this->hashtable->get_1($name);
    }
}

<<__DynamicallyCallable>>
function jclinit_InputRobotFactory(): void {
    \org\allbinary\input\automation\robot\InputRobotFactory::jclinit();
}

