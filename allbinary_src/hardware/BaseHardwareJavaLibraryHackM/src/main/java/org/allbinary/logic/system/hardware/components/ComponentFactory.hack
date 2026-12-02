// Generated Code Do Not Modify
namespace org\allbinary\logic\system\hardware\components;

class ComponentFactory extends \java\lang\Object_ {
    public dynamic $VGA = null;
    public dynamic $IDE = null;
    public dynamic $SCSI = null;
    public dynamic $BRIDGE = null;
    public dynamic $ETHERNET = null;
    public dynamic $USB = null;
    public dynamic $MULTIMEDIA = null;
    public dynamic $PCI = null;
    public dynamic $RAID = null;
    public dynamic $SMBUS = null;
    public dynamic $PIC = null;
    public dynamic $Class = null;
    public dynamic $UNKNOWN = null;
    public static bool $jci_ComponentFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_ComponentFactory) {
            return;
        }
        self::$jci_ComponentFactory = true;
        self::$instance = (new \org\allbinary\logic\system\hardware\components\ComponentFactory())->jinit_ComponentFactory_0();
    }

    public function initFields_ComponentFactory(): this {
        $this->VGA = (new \org\allbinary\logic\system\hardware\components\Component())->jinit_Component_1('VGA');
        $this->IDE = (new \org\allbinary\logic\system\hardware\components\Component())->jinit_Component_1('IDE');
        $this->SCSI = (new \org\allbinary\logic\system\hardware\components\Component())->jinit_Component_1('SCSI');
        $this->BRIDGE = (new \org\allbinary\logic\system\hardware\components\Component())->jinit_Component_1('bridge');
        $this->ETHERNET = (new \org\allbinary\logic\system\hardware\components\Component())->jinit_Component_1('Ethernet');
        $this->USB = (new \org\allbinary\logic\system\hardware\components\Component())->jinit_Component_1('USB');
        $this->MULTIMEDIA = (new \org\allbinary\logic\system\hardware\components\Component())->jinit_Component_1('Multimedia');
        $this->PCI = (new \org\allbinary\logic\system\hardware\components\Component())->jinit_Component_1('PCI');
        $this->RAID = (new \org\allbinary\logic\system\hardware\components\Component())->jinit_Component_1('RAID');
        $this->SMBUS = (new \org\allbinary\logic\system\hardware\components\Component())->jinit_Component_1('SMBus');
        $this->PIC = (new \org\allbinary\logic\system\hardware\components\Component())->jinit_Component_1('PIC');
        $this->Class = (new \org\allbinary\logic\system\hardware\components\Component())->jinit_Component_1('Class');
        $this->UNKNOWN = (new \org\allbinary\logic\system\hardware\components\Component())->jinit_Component_1(\org\allbinary\string\CommonStrings::getInstance_0()->UNKNOWN);
        return $this;
    }

    public function jinit_ComponentFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ComponentFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_ComponentFactory(): void {
    \org\allbinary\logic\system\hardware\components\ComponentFactory::jclinit();
}

