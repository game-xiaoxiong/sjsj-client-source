package control.pass.passType
{
   import cfg.Global;
   import control.DelayManage;
   import flash.display.MovieClip;
   import flash.events.Event;
   import uiComponent.window.ResetUIComponent;
   import utils.DisplayTool;
   
   public class SpecialShowProtect extends ResetUIComponent
   {
      
      private var m_mcProtect:MovieClip;
      
      private var m_mcDangerous:MovieClip;
      
      private var m_shouldPlayProtect:Boolean;
      
      private var m_shouldPlayDangerous:Boolean;
      
      public function SpecialShowProtect()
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
         m_mcProtect = Global.g_ResourcesManager.getResForDisObj("Fla_Protect_Mc") as MovieClip;
         DisplayTool.stopMovieClip(m_mcProtect);
         m_mcProtect.visible = false;
         this.addChild(m_mcProtect);
         m_mcProtect.x = 258;
         m_mcProtect.y = 370;
         this.realPlayProtect();
         m_mcDangerous = Global.g_ResourcesManager.getResForDisObj("Fla_Dangerous_Mc") as MovieClip;
         DisplayTool.stopMovieClip(m_mcDangerous);
         m_mcDangerous.visible = false;
         this.addChild(m_mcDangerous);
         m_mcDangerous.x = 258;
         m_mcDangerous.y = 370;
         this.realPlayDangerous();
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
      
      public function playDangerous() : void
      {
         m_shouldPlayDangerous = true;
         this.realPlayDangerous();
      }
      
      private function realPlayDangerous() : void
      {
         if(this.m_loadCompleted)
         {
            if(this.m_shouldPlayDangerous)
            {
               this.m_shouldPlayDangerous = false;
               DisplayTool.playMovieClip(m_mcDangerous);
               this.m_mcDangerous.gotoAndPlay(1);
               m_mcDangerous.visible = true;
               m_mcDangerous.addEventListener("STOP",onDangerousStop);
            }
         }
      }
      
      private function onDangerousStop(param1:Event) : void
      {
         DisplayTool.stopMovieClip(m_mcDangerous);
         this.m_mcDangerous.visible = false;
      }
      
      public function playProtect() : void
      {
         m_shouldPlayProtect = true;
         this.realPlayProtect();
      }
      
      private function realPlayProtect() : void
      {
         if(this.m_loadCompleted)
         {
            if(this.m_shouldPlayProtect)
            {
               this.m_shouldPlayProtect = false;
               DelayManage.getInstance().doDelay(3000,delayPlayProtect);
            }
         }
      }
      
      private function delayPlayProtect() : void
      {
         DisplayTool.playMovieClip(m_mcProtect);
         this.m_mcProtect.gotoAndPlay(1);
         m_mcProtect.visible = true;
         m_mcProtect.addEventListener("STOP",onProtectStop);
      }
      
      private function onProtectStop(param1:Event) : void
      {
         DisplayTool.stopMovieClip(m_mcProtect);
         this.m_mcProtect.visible = false;
      }
   }
}

