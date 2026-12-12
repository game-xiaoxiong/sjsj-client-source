package newFunc.weekActivityLimit
{
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import ui.commonComponent.CommonWindow;
   import uiComponent.grid.F_absGrid;
   import utils.CommonUtils;
   
   public class SignPanel extends CommonWindow
   {
      
      private static const ITEM_COUNT:int = 3;
      
      private var m_mainView:MovieClip;
      
      private var m_mcProgress:MovieClip;
      
      private var m_mcRedPoint:MovieClip;
      
      private var m_had:MovieClip;
      
      private var m_gridReward:F_absGrid;
      
      private var percentList:Array = [25,50,75,100];
      
      private var m_gunziEffVec:Vector.<MovieClip>;
      
      private var m_rewardItemVec:Vector.<SignItem>;
      
      private var m_reward:Object;
      
      public function SignPanel(param1:MovieClip)
      {
         super();
         m_mainView = param1;
         initUI();
      }
      
      private function initUI() : void
      {
         var _loc1_:int = 0;
         m_mcProgress = m_mainView["fla_mcProgress"];
         m_mcProgress.gotoAndStop(1);
         m_mcRedPoint = m_mainView["fla_mcRedPoint"];
         m_mcRedPoint.visible = false;
         m_had = m_mainView["fla_mcHasGet"];
         m_had.visible = false;
         m_gridReward = new F_absGrid(0,m_mainView["fla_gridWeekReward"]);
         m_reward = WeekActivityLimitControl.getInstance().getSignRewardById(4);
         var _loc3_:Array = CommonUtils.readRewardArrFromXML(m_reward["RewardList"]);
         var _loc2_:PropBaseData = _loc3_[0];
         m_gridReward.addOrUpdateIcon(_loc2_);
         m_gridReward.addGrey = true;
         m_gridReward.enabled = true;
         m_gridReward.buttonMode = true;
         m_gridReward.addEventListener("click",onGridClick);
         m_gunziEffVec = new Vector.<MovieClip>();
         m_rewardItemVec = new Vector.<SignItem>();
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            if(_loc1_ < 3)
            {
               m_rewardItemVec.push(new SignItem(m_mainView["fla_mcItem" + (_loc1_ + 1)] as MovieClip,this,_loc1_ + 1));
            }
            m_gunziEffVec.push(m_mainView["fla_mcWeekPoint" + _loc1_]);
            m_gunziEffVec[_loc1_].gotoAndStop(1);
            _loc1_++;
         }
      }
      
      override public function set visible(param1:Boolean) : void
      {
         super.visible = param1;
         this.m_mainView.visible = param1;
      }
      
      private function onGridClick(param1:MouseEvent) : void
      {
         WeekActivityLimitSend.requestSignRewardData(-1);
      }
      
      public function update() : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         if(!m_mainView)
         {
            return;
         }
         _loc2_ = 0;
         while(_loc2_ < m_rewardItemVec.length)
         {
            m_rewardItemVec[_loc2_].update();
            _loc2_++;
         }
         var _loc3_:Array = [];
         _loc3_ = WeekActivityLimitControl.getInstance().m_signRewardArr;
         var _loc1_:int = WeekActivityLimitControl.getInstance().m_signWeek;
         m_gridReward.addGrey = _loc1_ != 4;
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            if(_loc2_ <= _loc1_ - 1)
            {
               m_gunziEffVec[_loc2_].gotoAndStop(2);
               m_mcProgress.gotoAndStop(percentList[_loc2_]);
            }
            if(_loc3_.length > 0)
            {
               if(_loc3_[_loc2_][0] == -1 && _loc1_ >= 4)
               {
                  m_mcRedPoint.visible = _loc3_[_loc2_][1] == 0;
                  m_had.visible = _loc3_[_loc2_][1] == 1;
               }
            }
            _loc2_++;
         }
      }
   }
}

