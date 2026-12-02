// Generated Code Do Not Modify
namespace org\allbinary\logic\system\hardware\linux;

class PCComponentFactory extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $componentFactory = null;
    public static bool $jci_PCComponentFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_PCComponentFactory) {
            return;
        }
        self::$jci_PCComponentFactory = true;
        self::$instance = (new \org\allbinary\logic\system\hardware\linux\PCComponentFactory())->jinit_PCComponentFactory_0();
    }

    public function initFields_PCComponentFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->componentFactory = \org\allbinary\logic\system\hardware\components\ComponentFactory::getInstance_0();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_PCComponentFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_PCComponentFactory();
        return $this;
    }
    public function getInstance_2(dynamic $component, dynamic $componentData): dynamic {
        try {
            if (($component !== null)) {
                if ((\JS::compareTo_1($component, \JV::toString_0($this->componentFactory->ETHERNET)) == 0)) {
                    return (new \org\allbinary\logic\system\hardware\components\linux\Ethernet())->jinit_Ethernet_1($componentData);
                } else if ((\JS::compareTo_1($component, \JV::toString_0($this->componentFactory->BRIDGE)) == 0)) {
                    return (new \org\allbinary\logic\system\hardware\components\linux\Bridge())->jinit_Bridge_1($componentData);
                } else if ((\JS::compareTo_1($component, \JV::toString_0($this->componentFactory->IDE)) == 0)) {
                    return (new \org\allbinary\logic\system\hardware\components\linux\HardDriveController())->jinit_HardDriveController_1($componentData);
                } else if ((\JS::compareTo_1($component, \JV::toString_0($this->componentFactory->MULTIMEDIA)) == 0)) {
                    return (new \org\allbinary\logic\system\hardware\components\linux\Media())->jinit_Media_1($componentData);
                } else if ((\JS::compareTo_1($component, \JV::toString_0($this->componentFactory->SCSI)) == 0)) {
                    return (new \org\allbinary\logic\system\hardware\components\linux\HardDriveController())->jinit_HardDriveController_1($componentData);
                } else if ((\JS::compareTo_1($component, \JV::toString_0($this->componentFactory->USB)) == 0)) {
                    return (new \org\allbinary\logic\system\hardware\components\linux\Usb())->jinit_Usb_1($componentData);
                } else if ((\JS::compareTo_1($component, \JV::toString_0($this->componentFactory->VGA)) == 0)) {
                    return (new \org\allbinary\logic\system\hardware\components\linux\Video())->jinit_Video_1($componentData);
                } else if ((\JS::compareTo_1($component, \JV::toString_0($this->componentFactory->PCI)) == 0)) {
                    return (new \org\allbinary\logic\system\hardware\components\linux\PCI())->jinit_PCI_1($componentData);
                }
            }
            return (new \org\allbinary\logic\system\hardware\components\linux\Unknown())->jinit_Unknown_1($componentData);
        } catch (\Throwable $jxN71387) {
            $jcN71387 = \JR::caught($jxN71387);
            if (($jcN71387 is \java\lang\Exception)) {
                $e = $jcN71387;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->FACTORYERROR)) {
                $this->logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->GET_INSTANCE, $e);
            }
            return (new \org\allbinary\logic\system\hardware\components\linux\Unknown())->jinit_Unknown_1($commonStrings->EXCEPTION);
            } else {
                throw $jxN71387;
            }
        }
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
        } else if ((\JS::compareTo_1($component, \JV::toString_0($this->componentFactory->PCI)) == 0)) {
            return \JV::toString_0($this->componentFactory->PCI);
        }
        return \JV::toString_0($this->componentFactory->UNKNOWN);
    }
}

<<__DynamicallyCallable>>
function jclinit_PCComponentFactory(): void {
    \org\allbinary\logic\system\hardware\linux\PCComponentFactory::jclinit();
}

