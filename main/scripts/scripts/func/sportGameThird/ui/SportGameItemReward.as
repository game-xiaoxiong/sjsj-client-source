package func.sportGameThird.ui
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.DisplayObjectContainer;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.sportGameThird.data.SportGameActivityConfigData;
   import func.sportGameThird.protocal.SportSend;
   import ui.commonComponent.CommonSubUI;
   import uiComponent.grid.F_absGrid;
   import utils.StringUtil;
   import wx.core.UIComponent;
   
   public class SportGameItemReward extends CommonSubUI
   {
      
      private var m_gridVec:Vector.<F_absGrid>;
      
      private var m_btnReward:SimpleButton;
      
      public function SportGameItemReward(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc4_:PropBaseData = null;
         super.abs_initChildrenName();
         m_gridVec = new Vector.<F_absGrid>();
         _loc1_ = 1;
         while(_loc1_ <= 5)
         {
            m_gridVec.push(new F_absGrid(0,m_content["fla_grid" + _loc1_]));
            _loc1_++;
         }
         m_btnReward = m_content["fla_btnReward"];
         m_btnReward.visible = false;
         var _loc3_:Object = SportGameActivityConfigData.getInstance().getSportsRewardDataById(m_uiIndex);
         var _loc5_:Array = StringUtil.extractStringToArrayInArray(_loc3_["RewardListFemale"]);
         _loc2_ = 0;
         while(_loc2_ < m_gridVec.length)
         {
            if(_loc2_ < _loc5_.length)
            {
               _loc4_ = GameData.g_propList.getProp(_loc5_[_loc2_][0]);
               _loc4_.curHeapNum = _loc5_[_loc2_][1];
               m_gridVec[_loc2_].addOrUpdateIcon(_loc4_);
            }
            else
            {
               m_gridVec[_loc2_].visible = false;
            }
            _loc2_++;
         }
      }
      
      override public function abs_update() : void
      {
         super.abs_update();
      }
      
      public function SetVisible(param1:Boolean) : void
      {
         m_btnReward.visible = param1;
         m_btnReward.addEventListener("click",onClick);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         SportSend.requestNationReward();
      }
   }
}

