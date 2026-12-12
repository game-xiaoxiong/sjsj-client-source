package func.blessingWall
{
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.anniversary.blessingWall.AnniversaryBlessingRewardItem;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   import utils.DateManage;
   
   public class BlessingAnnouncePanel extends F_window
   {
      
      private static const ONE_PAGE_BLESSING:int = 3;
      
      private static const REWARD_COUNT:int = 4;
      
      private var m_mcTextVec:Vector.<OneBlessingItem>;
      
      private var m_btnBless:F_button;
      
      private var m_btnChange:F_button;
      
      private var m_commitTimes:F_label;
      
      private var m_limitTimes:int;
      
      private var m_mcRewardVec:Vector.<AnniversaryBlessingRewardItem>;
      
      private var m_currentIndex:int;
      
      private var m_selectedDay:int;
      
      private var m_textHasGetReward:F_label;
      
      public function BlessingAnnouncePanel()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         m_barType = 2;
         m_resourceList = ["BlessingWall"];
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("Fla_ChooseBlessing_Mc") as MovieClip;
         initName();
         m_mainView.x = -95;
         m_mainView.y = -30;
         super.createChildren();
         this.selectBlessing(Math.random() * 3);
         this.refreshPage();
         this.refreshTimes();
         this.refresh();
      }
      
      private function initName() : void
      {
         var _loc1_:int = 0;
         m_mcRewardVec = new Vector.<AnniversaryBlessingRewardItem>();
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            m_mcRewardVec.push(new AnniversaryBlessingRewardItem(m_mainView["fla_mcReward" + (_loc1_ + 1)]));
            _loc1_++;
         }
         m_mcTextVec = new Vector.<OneBlessingItem>();
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            m_mcTextVec.push(new OneBlessingItem(m_mainView["fla_blessingItem" + (_loc1_ + 1)],_loc1_));
            m_mcTextVec[_loc1_].addEventListener("select",onSelect);
            _loc1_++;
         }
         m_btnBless = new F_button(m_mainView["fla_btnBless"] as SimpleButton);
         m_btnBless.addEventListener("click",onBless);
         m_btnChange = new F_button(m_mainView["fla_btnChange"] as SimpleButton);
         m_btnChange.addEventListener("click",onChange);
         m_commitTimes = new F_label(m_mainView["fla_txtCommitTimes"] as TextField);
         m_commitTimes.visible = false;
         m_textHasGetReward = new F_label(m_mainView["fla_textHasGetReward"] as TextField);
         m_currentIndex = 1;
      }
      
      private function onSelect(param1:Event) : void
      {
         this.selectBlessing((param1.target as OneBlessingItem).index);
      }
      
      private function selectBlessing(param1:int) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            if(_loc2_ == param1)
            {
               this.m_mcTextVec[_loc2_].selected = true;
               this.m_selectedDay = this.m_mcTextVec[_loc2_].currentDay;
            }
            else
            {
               this.m_mcTextVec[_loc2_].selected = false;
            }
            _loc2_++;
         }
      }
      
      private function onBless(param1:MouseEvent) : void
      {
         if(m_limitTimes > 0)
         {
            BlessingWallControl.getInstance().requestCommitBless(this.m_selectedDay);
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("今日祝福次数已用完，请明天再来吧");
         }
      }
      
      private function onChange(param1:MouseEvent) : void
      {
         m_currentIndex += 3;
         this.refreshPage();
      }
      
      private function refreshPage() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            this.m_mcTextVec[_loc1_].resetDay(_loc1_ + m_currentIndex);
            if(this.m_mcTextVec[_loc1_].selected)
            {
               this.m_selectedDay = this.m_mcTextVec[_loc1_].currentDay;
            }
            _loc1_++;
         }
      }
      
      public function refreshTimes() : void
      {
         m_limitTimes = BlessingWallControl.getInstance().blessingData.getSendBlessNum();
         m_commitTimes.text = m_limitTimes.toString();
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         this.selectBlessing(Math.random() * 3);
         this.refreshTimes();
         this.refreshPage();
         this.refresh();
      }
      
      public function refresh() : void
      {
         var _loc4_:int = 0;
         var _loc6_:int = 0;
         var _loc1_:int = 0;
         var _loc7_:Array = BlessingWallControl.getInstance().blessingData.blessingReward;
         var _loc5_:int = BlessingWallControl.getInstance().blessingData.blessingCount;
         var _loc3_:int = 0;
         var _loc2_:int = -1;
         _loc4_ = 0;
         while(_loc4_ < 30)
         {
            if(int(_loc7_[_loc4_ + 1]) == 0 || 30 - _loc4_ <= 4 - _loc3_)
            {
               if(int(_loc7_[_loc4_ + 1]) == 0)
               {
                  if(_loc4_ + 1 <= _loc5_)
                  {
                     _loc6_ = 1;
                  }
                  else
                  {
                     _loc6_ = 0;
                  }
               }
               else
               {
                  _loc6_ = 2;
               }
               this.m_mcRewardVec[_loc3_].setDayAndStatus(_loc4_ + 1,_loc6_);
               if(_loc3_ == 0)
               {
                  _loc2_ = _loc6_;
               }
               if(++_loc3_ >= 4)
               {
                  break;
               }
            }
            _loc4_++;
         }
         this.m_textHasGetReward.visible = false;
         if(_loc2_ == 0)
         {
            _loc1_ = BlessingWallControl.getInstance().blessingData.blessingTimeStamp;
            if(!DateManage.getInstance().checkPassedTime(_loc1_,0))
            {
               PromptControl.getInstance().autoDestroyText("今天已领取过奖励，明天再来");
            }
         }
         this.refreshPage();
      }
   }
}

