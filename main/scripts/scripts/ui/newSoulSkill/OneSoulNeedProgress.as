package ui.newSoulSkill
{
   import flash.display.MovieClip;
   import uiComponent.F_displayPlugin;
   
   public class OneSoulNeedProgress extends F_displayPlugin
   {
      
      private var m_mcMain:MovieClip;
      
      private var m_proNeed:MovieClip;
      
      public function OneSoulNeedProgress(param1:MovieClip)
      {
         super(param1);
         m_mcMain = param1;
         InitUI();
      }
      
      private function InitUI() : void
      {
         m_proNeed = m_mcMain["fla_mcProgress"];
         m_proNeed.stop();
      }
      
      public function set percent(param1:int) : void
      {
         var _loc2_:int = Math.min(param1 * 50 / 100,m_proNeed.totalFrames - 1);
         m_proNeed.gotoAndStop(_loc2_);
      }
   }
}

