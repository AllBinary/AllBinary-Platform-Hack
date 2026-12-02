// Generated Code Do Not Modify
namespace org\allbinary\logic\io;

class AbIOSystem extends \java\lang\Object_ {
    public dynamic $type = null;
    public static bool $jci_AbIOSystem = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_AbIOSystem) {
            return;
        }
        self::$jci_AbIOSystem = true;
        self::$instance = (new \org\allbinary\logic\io\AbIOSystem())->jinit_AbIOSystem_0();
    }

    public function initFields_AbIOSystem(): this {
        $this->type = 'java.io';
        return $this;
    }

    public function jinit_AbIOSystem_0(): this {
        $this->jinit_Object_0();
        $this->initFields_AbIOSystem();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function getType_0(): dynamic {
        return $this->type;
    }
    public function isType_1(dynamic $type): bool {
        if ((\JS::compareTo_1($this->type, $type) == 0)) {
            return true;
        } else {
            return false;
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_AbIOSystem(): void {
    \org\allbinary\logic\io\AbIOSystem::jclinit();
}

