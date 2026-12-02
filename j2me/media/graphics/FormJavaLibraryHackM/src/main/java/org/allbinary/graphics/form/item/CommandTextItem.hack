// Generated Code Do Not Modify
namespace org\allbinary\graphics\form\item;

class CommandTextItem extends \org\allbinary\graphics\form\item\ABTextItem {
    public dynamic $command = null;
    public static bool $jci_CommandTextItem = false;

    public static function jclinit(): void {
        if (self::$jci_CommandTextItem) {
            return;
        }
        self::$jci_CommandTextItem = true;
    }

    public function initFields_CommandTextItem(): this {
        return $this;
    }
    public function jinit_CommandTextItem_5(dynamic $command, int $layout, dynamic $altText, dynamic $backgroundBasicColor, dynamic $foregroundBasicColor): this {
        $this->jinit_ABTextItem_5($command->getLabel_0(), $layout, $altText, $backgroundBasicColor, $foregroundBasicColor);
        $this->initFields_CommandTextItem();
        $this->command = $command;
        return $this;
    }
    public function isFocusable_0(): bool {
        return true;
    }
    public function getCommand_0(): dynamic {
        return $this->command;
    }
}

<<__DynamicallyCallable>>
function jclinit_CommandTextItem(): void {
    \org\allbinary\graphics\form\item\CommandTextItem::jclinit();
}

