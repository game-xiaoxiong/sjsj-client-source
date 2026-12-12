package ui.soul.soulInfo.weaponSoul.soulTreasure
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.utils.Dictionary;
   import func.kingdom.data.KingdomDataControl;
   import net.protocol.soul.Send;
   import ui.commonComponent.CommonWindow;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   
   public class BarrackReward extends CommonWindow
   {
      
      private static const OLD_BARRACK_REWARD_LIST:Array = [12203,12204,12205,12206,12207];
      
      private static const OLD_BARRACK_LIST:Array = [5001,5002,5003];
      
      private var m_txtExplain:F_label;
      
      private var m_vecReward:Vector.<F_absGrid>;
      
      private var m_btnGetReward:SimpleButton;
      
      public function BarrackReward()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:F_absGrid = null;
         var _loc2_:int = 0;
         super.abs_initChildrenName();
         m_txtExplain = new F_label(m_mainView["fla_txtExplain"]);
         m_vecReward = new Vector.<F_absGrid>();
         _loc2_ = 1;
         while(_loc2_ <= 6)
         {
            _loc1_ = new F_absGrid(_loc2_,m_mainView["fla_mcReward" + _loc2_]);
            m_vecReward.push(_loc1_);
            _loc2_++;
         }
         m_btnGetReward = m_mainView["fla_btnGetReward"];
         RegisterEvent();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "BarrackReward";
         mainViewClass = "BarrackReward_Main";
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         m_mainView.x = 100;
         m_mainView.y = 20;
         ShowReward();
      }
      
      private function RegisterEvent() : void
      {
         m_btnGetReward.addEventListener("click",OnBtnGetRewardClicked);
      }
      
      private function OnBtnGetRewardClicked(param1:MouseEvent) : void
      {
         Send.getOldBarrackReward();
         this.hide();
      }
      
      private function ShowReward() : void
      {
         var _loc4_:PropBaseData = null;
         var _loc1_:int = 0;
         var _loc8_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc9_:Array = [];
         var _loc10_:Dictionary = new Dictionary();
         for each(var _loc3_:int in OLD_BARRACK_REWARD_LIST)
         {
            _loc4_ = GameData.g_propList.getProp(_loc3_);
            _loc4_.curHeapNum = 0;
            _loc9_.push(_loc4_);
         }
         for each(var _loc7_:int in OLD_BARRACK_LIST)
         {
            _loc1_ = KingdomDataControl.getInstance().getBuildingLevel(_loc7_);
            _loc8_ = (_loc1_ - 1) / 5;
            if(_loc8_ < OLD_BARRACK_REWARD_LIST.length)
            {
               _loc5_ = 0;
               while(_loc5_ <= _loc8_)
               {
                  _loc4_ = _loc9_[_loc5_] as PropBaseData;
                  _loc4_.curHeapNum++;
                  _loc5_++;
               }
            }
            if(_loc10_[_loc1_] == null)
            {
               _loc10_[_loc1_] = 0;
            }
            _loc10_[_loc1_]++;
         }
         _loc6_ = 0;
         while(_loc6_ < _loc9_.length)
         {
            if((_loc9_[_loc6_] as PropBaseData).curHeapNum != 0)
            {
               m_vecReward[_loc6_].addOrUpdateIcon(_loc9_[_loc6_]);
            }
            _loc6_++;
         }
         m_txtExplain.text = "您当前有:\n";
         for(var _loc2_ in _loc10_)
         {
            m_txtExplain.text += _loc2_ + "级兵营" + _loc10_[_loc2_] + "座\n";
         }
         m_txtExplain.text += "补偿奖励为:";
      }
   }
}

