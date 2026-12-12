package myconsole
{
   import com.junkbyte.console.Cc;
   import flash.display.Sprite;
   
   public class FlashConsole extends Sprite
   {
      
      public function FlashConsole()
      {
         super();
         this.SetupConsoleControler();
         this.SetupSlashCommands();
         MsgTracker.GetInstance().Init();
      }
      
      public function init() : void
      {
      }
      
      private function SetupConsoleControler() : void
      {
         Cc.config.style.backgroundAlpha = 0.75;
         Cc.startOnStage(this,"`");
         Cc.config.commandLineAllowed = true;
         Cc.config.remotingPassword = "";
         Cc.remoting = true;
         Cc.commandLine = true;
         Cc.height = 220;
      }
      
      private function SetupSlashCommands() : void
      {
      }
   }
}

