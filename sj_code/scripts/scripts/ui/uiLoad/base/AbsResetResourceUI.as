package ui.uiLoad.base
{
   import control.load.IProxyMsg;
   import control.load.IResetResourceWithProgress;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.text.TextField;
   import utils.DisplayTool;
   
   public class AbsResetResourceUI extends Sprite implements IResetResourceWithProgress
   {
      
      protected var m_progressUI:MovieClip;
      
      protected var m_percent:TextField;
      
      protected var m_loadBar:MovieClip;
      
      protected var m_progress:int;
      
      protected var m_isCompleted:Boolean;
      
      public function AbsResetResourceUI()
      {
         super();
         this.m_isCompleted = false;
         this.m_progress = 0;
      }
      
      public function resetResource(param1:IProxyMsg) : void
      {
         this.m_isCompleted = true;
      }
      
      public function get progress() : Number
      {
         return this.m_progress * 0.01;
      }
      
      public function onProgress(param1:Number) : void
      {
         if(this.m_isCompleted == true)
         {
            return;
         }
         this.m_progress = int(param1 * 100);
         if(this.m_progress > 100)
         {
            this.m_progress = 100;
         }
         if(visible == false || !parent)
         {
            return;
         }
         if(!this.m_progressUI)
         {
            return;
         }
         if(!this.m_progressUI.parent || !contains(this.m_progressUI))
         {
            DisplayTool.removeFromStage(this.m_progressUI);
            addChild(this.m_progressUI);
         }
         if(Boolean(this.m_percent))
         {
            this.m_percent.text = this.m_progress + "%";
         }
         if(Boolean(this.m_loadBar))
         {
            this.m_loadBar.gotoAndStop(this.m_progress);
         }
      }
      
      public function set progressUI(param1:MovieClip) : void
      {
         this.m_progressUI = param1;
      }
      
      public function set bar(param1:MovieClip) : void
      {
         this.m_loadBar = param1;
      }
      
      public function set percentTF(param1:TextField) : void
      {
         this.m_percent = param1;
      }
   }
}

