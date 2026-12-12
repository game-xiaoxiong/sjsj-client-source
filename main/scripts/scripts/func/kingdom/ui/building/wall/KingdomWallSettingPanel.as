package func.kingdom.ui.building.wall
{
   import flash.display.MovieClip;
   import func.kingdom.data.KingdomDataControl;
   import func.kingdom.data.WallBuildingData;
   import ui.commonComponent.CommonWindow;
   
   public class KingdomWallSettingPanel extends CommonWindow
   {
      
      private var m_pageSetSoul:WallSetSoul;
      
      private var m_pageSetSoldier:WallSetSoldier;
      
      private var m_wallData:WallBuildingData;
      
      public function KingdomWallSettingPanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_pageSetSoldier = new WallSetSoldier(m_mainView["fla_mcSoldier"],this,0);
         m_pageSetSoul = new WallSetSoul(m_mainView["fla_mcSoul"],this,0);
         m_wallData = KingdomDataControl.getInstance().getBuildingData(6) as WallBuildingData;
         this.x = (1000 - m_mainView.width) / 2;
         this.y = (560 - m_mainView.height) / 2 - 20;
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "KingdomLevel";
         mainViewClass = "KingdomLevel_SettingWall_Mc";
      }
      
      public function afterSetSoul() : void
      {
         m_pageSetSoldier.visible = false;
         m_pageSetSoul.visible = false;
         m_pageSetSoldier.visible = true;
         m_pageSetSoldier.abs_update();
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         m_pageSetSoul.visible = false;
         m_pageSetSoldier.visible = false;
         m_pageSetSoul.visible = true;
         m_pageSetSoul.curSoul = m_wallData.curSoul;
         m_wallData.tempSoldier = m_wallData.fightSoldierArr.concat();
         m_pageSetSoul.abs_update();
      }
      
      override public function hide() : void
      {
         super.hide();
         m_pageSetSoul.removePlayerImage();
      }
   }
}

