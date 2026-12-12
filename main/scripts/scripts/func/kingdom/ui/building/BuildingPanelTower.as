package func.kingdom.ui.building
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.kingdom.KingdomModule;
   import func.kingdom.data.KingdomDataControl;
   import func.kingdom.data.TowerBuildingData;
   import func.kingdom.kingdomTower.KingdomTowerConfigData;
   
   public class BuildingPanelTower extends BaseBuildingPanel
   {
      
      private var m_txtArrows:TextField;
      
      private var m_btnBuild:SimpleButton;
      
      private var m_towerData:TowerBuildingData;
      
      public function BuildingPanelTower(param1:int, param2:MovieClip = null)
      {
         super(param1,param2);
      }
      
      override protected function initName() : void
      {
         super.initName();
         m_txtArrows = m_mainView["fla_txtArrow"];
         m_btnBuild = m_mainView["fla_btnBuild"];
         m_towerData = KingdomDataControl.getInstance().getBuildingData(7) as TowerBuildingData;
         m_btnBuild.addEventListener("click",onClick);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         KingdomModule.getInstance().createArrow();
      }
      
      override public function show() : void
      {
         super.show();
         if(!this.m_loadCompleted)
         {
            return;
         }
      }
      
      override public function update(param1:int = 0) : void
      {
         if(!this.m_loadCompleted)
         {
            return;
         }
         super.update(param1);
         var _loc2_:int = KingdomTowerConfigData.getInstance().getMaxArrow(m_towerData.level);
         m_txtArrows.text = m_towerData.arrowNum.toString() + "/" + _loc2_ + " 支";
      }
   }
}

