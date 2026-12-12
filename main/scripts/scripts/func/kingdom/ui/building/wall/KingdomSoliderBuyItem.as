package func.kingdom.ui.building.wall
{
   import control.MoneyControl;
   import flash.display.DisplayObjectContainer;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.text.TextField;
   import func.kingdom.data.KingdomDataControl;
   import func.kingdom.data.KingdomSoldierConfigData;
   import func.kingdom.data.KingdomSoldierConfigDataItem;
   import func.kingdom.data.KingdomWallConfigData;
   import func.kingdom.data.WallBuildingData;
   import func.kingdom.protocal.KingdomWallSend;
   import func.rewardBubble.NumberMoveItem;
   import ui.commonComponent.CommonSubUI;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   import utils.StringUtil;
   import wx.core.UIComponent;
   
   public class KingdomSoliderBuyItem extends CommonSubUI
   {
      
      private var m_grid:F_absGrid;
      
      private var m_txtName:TextField;
      
      private var m_txtOwn:TextField;
      
      private var m_txtFood:TextField;
      
      private var m_txtStone:TextField;
      
      private var m_txtCopper:TextField;
      
      private var m_btnBuy:SimpleButton;
      
      private var m_wallData:WallBuildingData;
      
      private var m_resEnable:Array = [];
      
      public function KingdomSoliderBuyItem(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_grid = new F_absGrid(0,m_content["fla_mcGrid"]);
         m_txtCopper = m_content["fla_txtCopper"];
         m_txtFood = m_content["fla_txtFood"];
         m_txtName = m_content["fla_txtName"];
         m_txtOwn = m_content["fla_txtOwn"];
         m_txtStone = m_content["fla_txtStone"];
         m_btnBuy = m_content["fla_btnBuy"];
         m_btnBuy.addEventListener("click",onBuyClick);
         m_wallData = KingdomDataControl.getInstance().getBuildingData(6) as WallBuildingData;
      }
      
      private function onBuyClick(param1:MouseEvent) : void
      {
         var _loc2_:NumberMoveItem = null;
         switch(checkResStatus())
         {
            case 0:
               _loc2_ = new NumberMoveItem(1,m_txtName.localToGlobal(new Point(0,0)));
               _loc2_.start();
               KingdomWallSend.request_unify_expedition_buy_wall_soldier(m_cfgIndex);
               break;
            case 1:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("肉块不足");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("石块不足");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("铜币不足");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("已达到上限，升级城墙可以提高士兵上限");
         }
      }
      
      override public function abs_update() : void
      {
         super.abs_update();
         var _loc5_:KingdomSoldierConfigDataItem = KingdomSoldierConfigData.getInstance().getItem(m_cfgIndex);
         var _loc3_:int = KingdomDataControl.getInstance().getRealResNumByType(34);
         var _loc1_:int = KingdomDataControl.getInstance().getRealResNumByType(33);
         var _loc2_:int = int(MoneyControl.getInstance().copper);
         m_grid.addOrUpdateIcon(_loc5_.prop);
         m_txtName.text = _loc5_.name;
         setText(m_txtCopper,_loc5_.resCopper,_loc2_);
         setText(m_txtFood,_loc5_.resFood,_loc3_);
         setText(m_txtStone,_loc5_.resStone,_loc1_);
         var _loc4_:int = int(KingdomWallConfigData.getInstance().getItem(m_wallData.level).fixedSoldierNum[m_cfgIndex - 1]);
         m_txtOwn.text = m_wallData.haveSoldierArr[m_cfgIndex - 1] + "/" + _loc4_;
      }
      
      private function checkResStatus() : int
      {
         var _loc5_:KingdomSoldierConfigDataItem = KingdomSoldierConfigData.getInstance().getItem(m_cfgIndex);
         var _loc3_:int = KingdomDataControl.getInstance().getRealResNumByType(34);
         var _loc1_:int = KingdomDataControl.getInstance().getRealResNumByType(33);
         var _loc2_:int = int(MoneyControl.getInstance().copper);
         var _loc4_:int = int(KingdomWallConfigData.getInstance().getItem(m_wallData.level).fixedSoldierNum[m_cfgIndex - 1]);
         if(m_wallData.haveSoldierArr[m_cfgIndex - 1] == _loc4_)
         {
            return 4;
         }
         if(_loc3_ < _loc5_.resFood)
         {
            return 1;
         }
         if(_loc1_ < _loc5_.resStone)
         {
            return 2;
         }
         if(_loc2_ < _loc5_.resCopper)
         {
            return 3;
         }
         return 0;
      }
      
      private function setText(param1:TextField, param2:int, param3:int) : void
      {
         var _loc4_:String = null;
         if(param2 <= param3)
         {
            _loc4_ = "\'#990000\'";
         }
         else
         {
            _loc4_ = "\'#ff0000\'";
         }
         param1.htmlText = StringUtil.format("<font color={0}>{1}</font",_loc4_,param2);
      }
   }
}

