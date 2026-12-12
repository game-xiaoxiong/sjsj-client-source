package control.pass.passType
{
   import cfg.Global;
   import flash.display.MovieClip;
   import ui.loading.FightLoadingControl;
   import uiComponent.movieClip.F_McNumber;
   import uiComponent.window.ResetUIComponent;
   
   public class SpecialShowTimeOver extends ResetUIComponent
   {
      
      private static const RED_LIMIT:int = 30;
      
      private var m_restTimeRed:F_McNumber;
      
      private var m_restTimeBlue:F_McNumber;
      
      private var m_content:MovieClip;
      
      private var m_currentTime:int;
      
      public function SpecialShowTimeOver()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         m_barType = 0;
         this.m_layer = 7;
         m_resourceList = ["InstanceView"];
         this.closeByEsc = false;
      }
      
      override protected function createChildren() : void
      {
         super.createChildren();
         m_content = Global.g_ResourcesManager.getResForDisObj("Fla_RestTime_Mc") as MovieClip;
         m_restTimeRed = new F_McNumber(m_content["fla_mcRestTimeRed"],FightLoadingControl.RED_NUM_ARR);
         m_restTimeBlue = new F_McNumber(m_content["fla_mcRestTimeBlue"],FightLoadingControl.BLUE_NUM_ARR);
         this.addChild(m_content);
         m_content.x = 310;
         m_content.y = 395;
         this.showCurrentTime();
      }
      
      override public function show() : void
      {
         super.show();
         if(m_startLoad == false)
         {
            startLoad();
            return;
         }
      }
      
      public function set currentTime(param1:int) : void
      {
         if(this.m_currentTime != param1)
         {
            this.m_currentTime = param1;
            this.showCurrentTime();
         }
      }
      
      private function showCurrentTime() : void
      {
         if(this.m_loadCompleted)
         {
            if(this.m_currentTime <= 30)
            {
               this.m_restTimeBlue.visible = false;
               this.m_restTimeRed.visible = true;
               this.m_restTimeRed.setNumber(this.m_currentTime);
            }
            else
            {
               this.m_restTimeBlue.visible = true;
               this.m_restTimeRed.visible = false;
               this.m_restTimeBlue.setNumber(this.m_currentTime);
            }
         }
      }
      
      public function setVisble(param1:Boolean) : void
      {
         m_content.visible = param1;
      }
   }
}

