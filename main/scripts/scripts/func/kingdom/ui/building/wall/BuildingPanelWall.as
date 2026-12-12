package func.kingdom.ui.building.wall
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.kingdom.KingdomModule;
   import func.kingdom.data.KingdomDataControl;
   import func.kingdom.data.KingdomSoldierConfigData;
   import func.kingdom.data.KingdomSoldierConfigDataItem;
   import func.kingdom.data.WallBuildingData;
   import func.kingdom.protocal.KingdomAttackSend;
   import func.kingdom.protocal.KingdomWallSend;
   import func.kingdom.ui.building.BaseBuildingPanel;
   import uiComponent.grid.F_absGrid;
   import utils.ColorTool;
   import utils.FCopyObj;
   
   public class BuildingPanelWall extends BaseBuildingPanel
   {
      
      private var m_btnStrength:SimpleButton;
      
      private var m_btnBuy:SimpleButton;
      
      private var m_btnSetting:SimpleButton;
      
      private var m_btnTest:SimpleButton;
      
      private var m_gridVec:Vector.<F_absGrid>;
      
      private var m_txtDuration:TextField;
      
      private var m_wallData:WallBuildingData;
      
      private var m_settingPanel:KingdomWallSettingPanel;
      
      private var m_buyPanel:KingdomWallBuyPanel;
      
      private var m_mcLoadOrUnload:MovieClip;
      
      private var m_grid:F_absGrid;
      
      public function BuildingPanelWall(param1:int, param2:MovieClip = null)
      {
         super(param1,param2);
         m_settingPanel = new KingdomWallSettingPanel();
         m_buyPanel = new KingdomWallBuyPanel();
      }
      
      override protected function initName() : void
      {
         var _loc1_:int = 0;
         super.initName();
         m_btnSetting = m_mainView["fla_btnSetting"];
         m_btnBuy = m_mainView["fla_btnBuySoldier"];
         m_btnStrength = m_mainView["fla_btnStrength"];
         m_btnStrength.addEventListener("click",onStrengthClick);
         m_btnTest = m_mainView["fla_btnTest"];
         m_btnTest.visible = true;
         m_btnTest.addEventListener("click",onTest);
         m_gridVec = new Vector.<F_absGrid>();
         m_grid = new F_absGrid(0,m_mainView["fla_grid"]);
         m_mcLoadOrUnload = m_mainView["fla_btnUnLoad"] as MovieClip;
         m_mcLoadOrUnload.buttonMode = true;
         m_mcLoadOrUnload.addEventListener("click",onLoadOrUnloadClick);
         _loc1_ = 1;
         while(_loc1_ <= 12)
         {
            m_gridVec.push(new F_absGrid(0,m_mainView["fla_gridSoldier" + _loc1_]));
            _loc1_++;
         }
         m_btnSetting.addEventListener("click",onSettingClick);
         m_btnSetting.visible = false;
         m_btnBuy.addEventListener("click",onBuyClick);
         m_txtDuration = m_mainView["fla_txtDuration"];
         m_wallData = KingdomDataControl.getInstance().getBuildingData(6) as WallBuildingData;
         m_wallData.tempSoldier = m_wallData.fightSoldierArr.concat();
      }
      
      private function onTest(param1:MouseEvent) : void
      {
         KingdomAttackSend.request_unify_expedition_test_defense();
      }
      
      private function onStrengthClick(param1:MouseEvent) : void
      {
         KingdomModule.getInstance().consumeStone();
      }
      
      private function onLoadOrUnloadClick(param1:MouseEvent) : void
      {
         if(m_wallData.curSoul)
         {
            KingdomWallSend.request_unify_expedition_set_wall_soul("");
         }
         else
         {
            onSettingClick(param1);
         }
      }
      
      private function onBuyClick(param1:MouseEvent) : void
      {
         m_buyPanel.show();
      }
      
      private function onSettingClick(param1:MouseEvent) : void
      {
         m_settingPanel.show();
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
         var _loc3_:PropBaseData = null;
         var _loc2_:int = 0;
         var _loc4_:KingdomSoldierConfigDataItem = null;
         if(!this.m_loadCompleted)
         {
            return;
         }
         super.update(param1);
         m_settingPanel.readyToUpdateWhenMainData();
         m_buyPanel.readyToUpdateWhenMainData();
         m_txtDuration.text = m_wallData.duration.toString() + "%";
         if(m_wallData.curSoul)
         {
            _loc3_ = FCopyObj.clone(m_wallData.curSoul) as PropBaseData;
            _loc3_.lockState2 = 0;
            m_btnSetting.visible = true;
         }
         else
         {
            m_btnSetting.visible = false;
         }
         m_grid.addOrUpdateIcon(_loc3_);
         _loc2_ = 0;
         while(_loc2_ < KingdomSoldierConfigData.getInstance().getDicLength())
         {
            _loc4_ = KingdomSoldierConfigData.getInstance().getItem(_loc2_ + 1);
            _loc3_ = GameData.g_propList.getProp(_loc4_.prop.itemId);
            m_gridVec[_loc2_].addOrUpdateIcon(_loc3_);
            m_gridVec[_loc2_].setForceIconText(m_wallData.fightSoldierArr[_loc2_] + "/" + m_wallData.haveSoldierArr[_loc2_],1);
            if(m_wallData.haveSoldierArr[_loc2_] > 0)
            {
               m_gridVec[_loc2_].content.filters = [];
            }
            else
            {
               m_gridVec[_loc2_].content.filters = ColorTool.FILTER_GREY_COLOR;
            }
            _loc2_++;
         }
         (m_mcLoadOrUnload["fla_txt"] as TextField).mouseEnabled = false;
         m_mcLoadOrUnload["fla_txt"].text = m_wallData.curSoul == null ? "设置" : "卸下";
      }
   }
}

