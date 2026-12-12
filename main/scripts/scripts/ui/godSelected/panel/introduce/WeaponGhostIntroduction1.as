package ui.godSelected.panel.introduce
{
   import cfg.Global;
   import flash.display.MovieClip;
   import uiComponent.window.F_refreshWindow;
   import uiComponent.window.WindowPage;
   
   public class WeaponGhostIntroduction1 extends F_refreshWindow
   {
      
      public function WeaponGhostIntroduction1()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         this.hasMask = true;
         this.m_barType = 2;
         this.m_layer = 9;
         m_resourceList = ["WeaponGhostIntroduction"];
         m_pageClass = [WindowPage,WindowPage];
         m_pageNames = ["Page1","Page2"];
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_WeaponGhost_Synth_Introduction") as MovieClip;
         super.createChildren();
      }
   }
}

