package func.anniversary.blessingWall
{
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.anniversary.AnniversaryModule;
   import func.blessingWall.OneBlessingItem;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.movieClip.F_page;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   import utils.DateManage;
   
   public class AnniversaryChooseBlessingPanel extends F_window
   {
      
      private static const REWARD_COUNT:int = 4;
      
      private static const ONE_PAGE_BLESSING:int = 3;
      
      private var m_mcRewardVec:Vector.<AnniversaryBlessingRewardItem>;
      
      private var m_mcTextVec:Vector.<OneBlessingItem>;
      
      private var m_mcPage:F_page;
      
      private var m_btnBless:F_button;
      
      private var m_selectedDay:int;
      
      private var m_preShowPage:int;
      
      private var m_textHasGetReward:F_label;
      
      public function AnniversaryChooseBlessingPanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         m_barType = 2;
         m_resourceList = ["AnniversaryPanel"];
      }
      
      override public function show() : void
      {
         this.x = 70;
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         this.m_mcPage.changePage(int(Math.random() * this.m_mcPage.maxPage) + 1);
         this.selectBlessing(0);
         refresh();
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("Fla_ChooseBlessing_Mc") as MovieClip;
         initName();
         super.createChildren();
         this.m_mcPage.changePage(int(Math.random() * this.m_mcPage.maxPage) + 1);
         this.selectBlessing(0);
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
         m_mcPage = new F_page(m_mainView["fla_mcPage"] as MovieClip);
         m_mcPage.rollAround = true;
         m_mcPage.maxPage = (24 + 3 - 1) / 3;
         m_mcPage.addEventListener("change",onPageChange);
         m_btnBless = new F_button(m_mainView["fla_btnBless"] as SimpleButton);
         m_btnBless.addEventListener("click",onClick);
         m_textHasGetReward = new F_label(m_mainView["fla_textHasGetReward"] as TextField);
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
      
      private function onClick(param1:MouseEvent) : void
      {
         AnniversaryModule.getInstance().requestCommitBless(this.m_selectedDay);
      }
      
      private function onPageChange(param1:Event) : void
      {
         this.refreshPage();
      }
      
      public function setPage(param1:int) : void
      {
         this.m_mcPage.changePage(param1);
      }
      
      public function refresh() : void
      {
         var _loc4_:int = 0;
         var _loc6_:int = 0;
         var _loc1_:int = 0;
         var _loc7_:Array = AnniversaryModule.getInstance().blessingData.blessingReward;
         var _loc5_:int = AnniversaryModule.getInstance().blessingData.blessingCount;
         var _loc3_:int = 0;
         var _loc2_:int = -1;
         _loc4_ = 0;
         while(_loc4_ < 14)
         {
            if(int(_loc7_[_loc4_ + 1]) == 0 || 14 - _loc4_ <= 4 - _loc3_)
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
            _loc1_ = AnniversaryModule.getInstance().blessingData.blessingTimeStamp;
            if(!DateManage.getInstance().checkPassedTime(_loc1_,0))
            {
               PromptControl.getInstance().autoDestroyText("今天已领取过奖励，明天再来");
            }
         }
         this.refreshPage();
      }
      
      private function refreshPage() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            this.m_mcTextVec[_loc1_].resetDay((m_mcPage.currentPage - 1) * 3 + _loc1_ + 1);
            if(this.m_mcTextVec[_loc1_].selected)
            {
               this.m_selectedDay = this.m_mcTextVec[_loc1_].currentDay;
            }
            _loc1_++;
         }
      }
   }
}

