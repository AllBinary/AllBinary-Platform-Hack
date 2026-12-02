// Generated Code Do Not Modify
namespace org\allbinary\game\ag\ai;

class DiveAndDirectionalTrackingAICompositeVisitorFactory extends \java\lang\Object_ {
    public static bool $jci_DiveAndDirectionalTrackingAICompositeVisitorFactory = false;

    public static function jclinit(): void {
        if (self::$jci_DiveAndDirectionalTrackingAICompositeVisitorFactory) {
            return;
        }
        self::$jci_DiveAndDirectionalTrackingAICompositeVisitorFactory = true;
    }

    public function initFields_DiveAndDirectionalTrackingAICompositeVisitorFactory(): this {
        return $this;
    }

    public function jinit_DiveAndDirectionalTrackingAICompositeVisitorFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_DiveAndDirectionalTrackingAICompositeVisitorFactory();
        return $this;
    }
    public function getInstance_1(dynamic $diveBombAI): dynamic {
        return \org\allbinary\logic\util\visitor\Visitor::getInstance_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_DiveAndDirectionalTrackingAICompositeVisitorFactory(): void {
    \org\allbinary\game\ag\ai\DiveAndDirectionalTrackingAICompositeVisitorFactory::jclinit();
}

