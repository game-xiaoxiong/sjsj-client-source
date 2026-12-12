package
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.GameStateControl;
   import flash.display.Loader;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.net.URLRequest;
   import secondLoading.SecLoadingControl;
   import utils.*;
   
   [SWF(width="1000",height="560",backgroundColor="#000000",frameRate="29")]
   public class main extends Sprite
   {
      
      private var m_loadCode:Loader;
      
      private var m_loadInclude:Loader;
      
      private var m_request:URLRequest;
      
      public function main()
      {
         super();
         setGlobalErrorHandler(null);
         init();
      }
      
      private function init() : void
      {
         addEventListener("addedToStage",this.loadCodeSwfComplete);
      }
      
      public function loadCodeSwfComplete(param1:Event) : void
      {
         staticCFG.catch_cat_check_const = Math.random() * 10000 + 10000;
         param1.target.removeEventListener("complete",loadCodeSwfComplete);
         Global.g_Stage = this.stage;
         DisplayTool.removeFromStage(this);
         startGame();
         SecLoadingControl.getInstance().start();
      }
      
      private function startGame() : void
      {
         GameStateControl.getInstance().switchState(1);
      }
      
      private function setGlobalErrorHandler(param1:*) : void
      {
         if(!loaderInfo.hasOwnProperty("uncaughtErrorEvents"))
         {
            return;
         }
         Object(loaderInfo).uncaughtErrorEvents.addEventListener("uncaughtError",SystemUtils.onUncaughtError);
      }
   }
}

