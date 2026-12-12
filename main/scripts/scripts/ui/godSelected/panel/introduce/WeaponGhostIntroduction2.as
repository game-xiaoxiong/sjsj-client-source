package ui.godSelected.panel.introduce
{
   import ui.commonComponent.CommonWindow;
   
   public class WeaponGhostIntroduction2 extends CommonWindow
   {
      
      public function WeaponGhostIntroduction2()
      {
         super();
      }
      
      override protected function abs_initClassName() : void
      {
         m_layer = 9;
         hasMask = true;
         resourceName = "WeaponGhostIntroduction";
         mainViewClass = "SJ_WeaponGhost_Normal_Introduction";
      }
   }
}

