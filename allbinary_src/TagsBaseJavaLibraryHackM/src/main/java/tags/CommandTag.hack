// Generated Code Do Not Modify
namespace tags;

class CommandTag extends \tags\CustomTagSupport {
    public dynamic $tagStrings = null;
    public dynamic $command = null;
    public static bool $jci_CommandTag = false;

    public static function jclinit(): void {
        if (self::$jci_CommandTag) {
            return;
        }
        self::$jci_CommandTag = true;
    }

    public function initFields_CommandTag(): this {
        $this->tagStrings = \tags\TagStrings::getInstance_0();
        return $this;
    }
    public function jinit_CommandTag_0(): this {
        $this->jinit_CustomTagSupport_0();
        $this->initFields_CommandTag();
        return $this;
    }
    public function setCommand_1(dynamic $command): void {
        $this->command = $command;
    }
    public function getCommand_0(): dynamic {
        return $this->command;
    }
}

<<__DynamicallyCallable>>
function jclinit_CommandTag(): void {
    \tags\CommandTag::jclinit();
}

