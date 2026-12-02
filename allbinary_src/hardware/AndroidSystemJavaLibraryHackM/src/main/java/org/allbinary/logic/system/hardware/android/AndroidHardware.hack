// Generated Code Do Not Modify
namespace org\allbinary\logic\system\hardware\android;

class AndroidHardware extends \java\lang\Object_ implements \org\allbinary\logic\system\hardware\HardwareInterface {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $componentInterfaceVector = null;
    public dynamic $PROC_BUS_INPUT_DIRECTORY = null;
    public dynamic $DEVICES = null;
    public int $MINHARDWARE = 0;
    public static bool $jci_AndroidHardware = false;

    public static function jclinit(): void {
        if (self::$jci_AndroidHardware) {
            return;
        }
        self::$jci_AndroidHardware = true;
    }

    public function initFields_AndroidHardware(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->componentInterfaceVector = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $this->PROC_BUS_INPUT_DIRECTORY = '/proc/bus/input/';
        $this->DEVICES = (\JR::s($this->PROC_BUS_INPUT_DIRECTORY) . 'devices/');
        $this->MINHARDWARE = 3;
        return $this;
    }
    public function jinit_AndroidHardware_0(): this {
        $this->jinit_Object_0();
        $this->initFields_AndroidHardware();
        $this->init_1($this->DEVICES);
        $size = $this->componentInterfaceVector->size_0();
        if (($size < $this->MINHARDWARE)) {
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('Not Enough Data For A Valid License On Linux'));
        }
        return $this;
    }
    public function init_1(dynamic $filePath): void {
        $lineNumberReader = \org\allbinary\logic\io\NullCloseable::$NULL_CLOSEABLE;
        try {
            $lineNumberReader = $this->get_1($filePath);
        } catch (\Throwable $jxN69943) {
            $jcN69943 = \JR::caught($jxN69943);
            if (($jcN69943 is \java\lang\Exception)) {
                $e = $jcN69943;
            $this->logUtil->put_4(('Hardware Data: ' . \JR::s($this->toString_0())), $this, $this->commonStrings->INIT, $e);
            throw \JR::t($e);
            } else {
                throw $jxN69943;
            }
        } finally {
            if (($lineNumberReader !== null)) {
                $lineNumberReader->close_0();
            }
        }
    }
    public function get_1(dynamic $filePath): dynamic {
        $this->componentInterfaceVector = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $pciFile = (new \java\io\FileReader())->jinit_FileReader_1($filePath);
        $lineNumberReader = (new \java\io\LineNumberReader())->jinit_LineNumberReader_1($pciFile);
        $this->logUtil->putF_3('File Found', $this, $this->commonStrings->CONSTRUCTOR);
        $nextLine = $lineNumberReader->readLine_0();
        while (($nextLine !== null)) {
            $nextLine = $lineNumberReader->readLine_0();
            $this->componentInterfaceVector->add_1((new \org\allbinary\logic\system\hardware\components\android\UnknownHardware())->jinit_UnknownHardware_1($nextLine));
        }
        return $lineNumberReader;
    }
    public function getComponent_1(int $index): dynamic {
        return $this->componentInterfaceVector->get_1($index);
    }
    public function toString_0(): dynamic {
        $stringBuilder = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $size = $this->componentInterfaceVector->size_0();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $componentInterface = $this->componentInterfaceVector->get_1($index);
            $stringBuilder->append_1($componentInterface->toString_0());
            $stringBuilder->append_1(\org\allbinary\string\CommonSeps::getInstance_0()->NEW_LINE);
        }
        return $stringBuilder->toString_0();
    }
    public function compareTo_1(dynamic $hardwareInterface): bool {
        return true;
    }
    public function difference_1(dynamic $hardwareInterface): dynamic {
        return \org\allbinary\logic\StdUtil::getInstance_0()->NULL_TABLE;
    }
}

<<__DynamicallyCallable>>
function jclinit_AndroidHardware(): void {
    \org\allbinary\logic\system\hardware\android\AndroidHardware::jclinit();
}

