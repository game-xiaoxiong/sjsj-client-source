package func.kingdom.ui.building.wall
{
   import flash.display.DisplayObjectContainer;
   import flash.events.Event;
   import flash.text.TextField;
   import func.kingdom.data.KingdomDataControl;
   import func.kingdom.data.KingdomSoldierConfigData;
   import func.kingdom.data.KingdomSoldierConfigDataItem;
   import func.kingdom.data.KingdomWallConfigData;
   import func.kingdom.data.WallBuildingData;
   import ui.commonComponent.CommonChooseNumItem;
   import ui.commonComponent.CommonSubUI;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   import utils.ColorTool;
   import wx.core.UIComponent;
   
   public class SoldierItem extends CommonSubUI
   {
      
      private var m_mcGrid:F_absGrid;
      
      private var m_txtName:TextField;
      
      private var m_txtNum:TextField;
      
      private var m_chooseNum:CommonChooseNumItem;
      
      private var m_wallData:WallBuildingData;
      
      private var m_configIndex:int;
      
      public function SoldierItem(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_chooseNum = new CommonChooseNumItem(m_content["fla_mcChooseNum"],m_parentPanel,m_uiIndex);
         m_chooseNum.addEventListener("change",onChooseNumChange);
         m_mcGrid = new F_absGrid(0,m_content["fla_grid"]);
         m_txtName = m_content["fla_txtName"];
         m_txtNum = m_content["fla_txtNum"];
         m_wallData = KingdomDataControl.getInstance().getBuildingData(6) as WallBuildingData;
      }
      
      private function onChooseNumChange(param1:Event) : void
      {
         m_wallData.tempSoldier[m_cfgIndex - 1] = m_chooseNum.curNum;
         if(m_wallData.getTotalFightNum() > KingdomWallConfigData.getInstance().getItem(m_wallData.level).fightSoldierNum)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("已达出战人数上限");
            m_chooseNum.curNum--;
         }
         dispatchEvent(new Event("change"));
      }
      
      override public function abs_update() : void
      {
         var _loc1_:int = 0;
         super.abs_update();
         _loc1_ = 0;
         while(_loc1_ < m_wallData.haveSoldierArr.length)
         {
            _loc1_++;
         }
         var _loc2_:KingdomSoldierConfigDataItem = KingdomSoldierConfigData.getInstance().getItem(m_cfgIndex);
         m_txtName.text = _loc2_.name;
         m_chooseNum.maxNum = m_wallData.haveSoldierArr[cfgIndex - 1];
         m_chooseNum.minNum = 0;
         m_chooseNum.curNum = m_wallData.tempSoldier[cfgIndex - 1];
         m_mcGrid.addOrUpdateIcon(_loc2_.prop);
         if(m_wallData.haveSoldierArr[cfgIndex - 1] <= 0)
         {
            m_mcGrid.content.filters = ColorTool.FILTER_GREY_COLOR;
         }
         else
         {
            m_mcGrid.content.filters = [];
         }
         m_txtNum.text = m_wallData.haveSoldierArr[cfgIndex - 1].toString();
      }
   }
}

