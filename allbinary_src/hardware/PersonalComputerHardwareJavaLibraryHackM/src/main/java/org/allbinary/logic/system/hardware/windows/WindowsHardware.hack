// Generated Code Do Not Modify
namespace org\allbinary\logic\system\hardware\windows;

class WindowsHardware extends \java\lang\Object_ implements \org\allbinary\logic\system\hardware\HardwareInterface {
    public dynamic $componentInterfaceVector = null;
    public dynamic $videoInterfaceVector = null;
    public dynamic $hardDriveControllerInterfaceVector = null;
    public dynamic $cpuInterfaceVector = null;
    public dynamic $usbInterfaceVector = null;
    public dynamic $ethernetInterfaceVector = null;
    public dynamic $multimediaInterfaceVector = null;
    public dynamic $fireWireInterfaceVector = null;
    public dynamic $bridgeInterfaceVector = null;
    public dynamic $hardDriveInterfaceVector = null;
    public dynamic $macInterfaceVector = null;
    public dynamic $monitorInterfaceVector = null;
    public dynamic $NAME = null;
    public int $MINHARDWARE = 0;
    public dynamic $componentFactory = null;
    public static bool $jci_WindowsHardware = false;

    public static function jclinit(): void {
        if (self::$jci_WindowsHardware) {
            return;
        }
        self::$jci_WindowsHardware = true;
    }

    public function initFields_WindowsHardware(): this {
        $this->NAME = 'Windows Hardware Profile';
        $this->MINHARDWARE = 0;
        $this->componentFactory = \org\allbinary\logic\system\hardware\components\ComponentFactory::getInstance_0();
        return $this;
    }
    public function jinit_WindowsHardware_0(): this {
        $this->jinit_Object_0();
        $this->initFields_WindowsHardware();
        try {
            $this->componentInterfaceVector = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
            $this->videoInterfaceVector = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
            $this->hardDriveControllerInterfaceVector = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
            $this->cpuInterfaceVector = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
            $this->usbInterfaceVector = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
            $this->ethernetInterfaceVector = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
            $this->multimediaInterfaceVector = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
            $this->fireWireInterfaceVector = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
            $this->bridgeInterfaceVector = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
            $this->hardDriveInterfaceVector = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
            $this->macInterfaceVector = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
            $this->monitorInterfaceVector = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
            if (($this->componentInterfaceVector->size_0() < $this->MINHARDWARE)) {
                throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('Not Enough Data For A Valid License On Windows'));
            }
        } catch (\Throwable $jxN69596) {
            $jcN69596 = \JR::caught($jxN69596);
            if (($jcN69596 is \java\lang\Exception)) {
                $e = $jcN69596;
            throw \JR::t($e);
            } else {
                throw $jxN69596;
            }
        }
        return $this;
    }
    public function getComponentType_1(dynamic $component): dynamic {
        if ((\JS::indexOf_1($component, \JV::toString_0($this->componentFactory->ETHERNET)) >= 0)) {
            return \JV::toString_0($this->componentFactory->ETHERNET);
        } else if ((\JS::indexOf_1($component, \JV::toString_0($this->componentFactory->BRIDGE)) >= 0)) {
            return \JV::toString_0($this->componentFactory->BRIDGE);
        } else if ((\JS::indexOf_1($component, \JV::toString_0($this->componentFactory->IDE)) >= 0)) {
            return \JV::toString_0($this->componentFactory->IDE);
        } else if ((\JS::indexOf_1($component, \JV::toString_0($this->componentFactory->MULTIMEDIA)) >= 0)) {
            return \JV::toString_0($this->componentFactory->MULTIMEDIA);
        } else if ((\JS::indexOf_1($component, \JV::toString_0($this->componentFactory->SCSI)) >= 0)) {
            return \JV::toString_0($this->componentFactory->SCSI);
        } else if ((\JS::indexOf_1($component, \JV::toString_0($this->componentFactory->USB)) >= 0)) {
            return \JV::toString_0($this->componentFactory->USB);
        } else if ((\JS::indexOf_1($component, \JV::toString_0($this->componentFactory->VGA)) >= 0)) {
            return \JV::toString_0($this->componentFactory->VGA);
        } else {
            return null;
        }
    }
    public function getMultimedia_1(int $index): dynamic {
        return $this->multimediaInterfaceVector->get_1($index);
    }
    public function getBridge_1(int $index): dynamic {
        return $this->bridgeInterfaceVector->get_1($index);
    }
    public function getCpu_1(int $index): dynamic {
        return $this->cpuInterfaceVector->get_1($index);
    }
    public function getEthernet_1(int $index): dynamic {
        return $this->ethernetInterfaceVector->get_1($index);
    }
    public function getFireWire_1(int $index): dynamic {
        return $this->fireWireInterfaceVector->get_1($index);
    }
    public function getHardDriveController_1(int $index): dynamic {
        return $this->hardDriveControllerInterfaceVector->get_1($index);
    }
    public function getHardDrive_1(int $index): dynamic {
        return $this->hardDriveInterfaceVector->get_1($index);
    }
    public function getMachineAccessControlAddress_1(int $index): dynamic {
        return $this->macInterfaceVector->get_1($index);
    }
    public function getMonitor_1(int $index): dynamic {
        return $this->monitorInterfaceVector->get_1($index);
    }
    public function getUsb_1(int $index): dynamic {
        return $this->usbInterfaceVector->get_1($index);
    }
    public function getVideo_1(int $index): dynamic {
        return $this->videoInterfaceVector->get_1($index);
    }
    public function getComponent_1(int $index): dynamic {
        return $this->componentInterfaceVector->get_1($index);
    }
    public function toString_0(): dynamic {
        $hardwareBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $size = $this->componentInterfaceVector->size_0();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $componentInterface = $this->componentInterfaceVector->get_1($index);
            $hardwareBuffer->append_1($componentInterface->toString_0());
            $hardwareBuffer->append_1(\org\allbinary\string\CommonSeps::getInstance_0()->NEW_LINE);
        }
        return $hardwareBuffer->toString_0();
    }
    public function compareTo_1(dynamic $hardwareInterface): bool {
        return true;
    }
    public function difference_1(dynamic $hardwareInterface): dynamic {
        return \org\allbinary\logic\StdUtil::getInstance_0()->NULL_TABLE;
    }
}

<<__DynamicallyCallable>>
function jclinit_WindowsHardware(): void {
    \org\allbinary\logic\system\hardware\windows\WindowsHardware::jclinit();
}

