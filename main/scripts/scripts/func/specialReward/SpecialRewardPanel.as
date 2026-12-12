package func.specialReward
{
   import cfg.Global;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.kingdom.KingdomModule;
   import func.kingdom.data.KingdomDataControl;
   import ui.activity.PromptMsgCanCallBack;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   
   public class SpecialRewardPanel extends F_window
   {
      
      protected static const REWARD_COUNT:int = 5;
      
      private var m_btnReward:F_button;
      
      protected var m_gridVec:Vector.<F_absGrid>;
      
      private var m_textBless:F_label;
      
      private var m_textTitle:F_label;
      
      private var m_currentId:int;
      
      public function SpecialRewardPanel(param1:int)
      {
         m_currentId = param1;
         super();
      }
      
      override protected function initialize() : void
      {
         this.hasMask = true;
         this.m_barType = 2;
         this.moveable = false;
         super.initialize();
         m_resourceList = ["SpecialReward"];
         this.x = 300;
         this.y = 150;
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("Fla_RewardPanel_Mc") as MovieClip;
         m_textBless = new F_label(m_mainView["fla_textBless"] as TextField);
         m_textTitle = new F_label(m_mainView["fla_textTitle"] as TextField);
         m_btnReward = new F_button(m_mainView["fla_btnReward"]);
         m_btnReward.addEventListener("click",onRequestReward);
         m_gridVec = new Vector.<F_absGrid>();
         this.initName();
         super.createChildren();
      }
      
      protected function initName() : void
      {
         var _loc6_:int = 0;
         var _loc2_:int = 0;
         var _loc4_:PropBaseData = null;
         var _loc1_:SpecialRewardData = SpecialRewardControl.getInstance().getRewardDataById(this.m_currentId);
         var _loc5_:Array = _loc1_.rewardArr;
         _loc2_ = 0;
         while(_loc2_ < 5)
         {
            m_gridVec.push(new F_absGrid(_loc2_ + 1,m_mainView["fla_mcGrid" + (_loc2_ + 1)]));
            if(_loc5_[_loc2_])
            {
               _loc4_ = GameData.g_propList.getProp(_loc5_[_loc2_][0]);
               _loc4_.curHeapNum = _loc5_[_loc2_][1];
               m_gridVec[_loc2_].addOrUpdateIcon(_loc4_);
            }
            else
            {
               m_gridVec[_loc2_].visible = false;
               _loc6_++;
            }
            _loc2_++;
         }
         var _loc3_:Number = m_gridVec[1].x - m_gridVec[0].x;
         _loc2_ = 0;
         while(_loc2_ < 5)
         {
            m_gridVec[_loc2_].x += _loc3_ / 2 * _loc6_;
            _loc2_++;
         }
      }
      
      protected function onRequestReward(param1:MouseEvent) : void
      {
         var _loc2_:String = null;
         var _loc3_:PromptMsgCanCallBack = null;
         this.windowClose();
         if(KingdomDataControl.kingdom_status == 1)
         {
            _loc2_ = "你尚未收复城池，请先收复城池再领取礼包。是否立刻前往城池？";
            _loc3_ = new PromptMsgCanCallBack(_loc2_,"系统提示",4,KingdomModule.getInstance().openPanel);
            PromptWindowControl.getInstance().prompt(_loc3_);
            return;
         }
      }
   }
}

