package func.sportGameThird.ui.subPage
{
   import control.prompt.PromptWindowControl;
   import data.soul.SoulSlotData;
   import flash.display.DisplayObjectContainer;
   import flash.events.MouseEvent;
   import func.sportGameThird.SportGameThirdControl;
   import func.sportGameThird.protocal.SportSend;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonSubUI;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGridSoul;
   import uiComponent.text.F_label;
   import wx.core.UIComponent;
   
   public class SportGameSubSoulStar extends CommonSubUI
   {
      
      private var m_vecVote:Vector.<F_absGridSoul>;
      
      private var m_vecStar:Vector.<F_absGridSoul>;
      
      private var m_txtVoteCnt:F_label;
      
      private var m_btnVote:F_button;
      
      private var m_iSelect:int;
      
      private var m_idSoul:int;
      
      public function SportGameSubSoulStar(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         var _loc2_:F_absGridSoul = null;
         super.abs_initChildrenName();
         m_vecVote = new Vector.<F_absGridSoul>();
         _loc1_ = 1;
         while(_loc1_ <= 7)
         {
            _loc2_ = new F_absGridSoul(m_content["fla_mcVote" + _loc1_]);
            _loc2_.getAvatar().cacheAsBitmap = true;
            _loc2_.getAvatar().scaleX = 1.05;
            _loc2_.getAvatar().scaleY = 1.05;
            _loc2_.setSlotId(_loc1_);
            m_vecVote.push(_loc2_);
            _loc1_++;
         }
         m_vecStar = new Vector.<F_absGridSoul>();
         _loc1_ = 1;
         while(_loc1_ <= 3)
         {
            m_vecStar.push(new F_absGridSoul(m_content["fla_mcStar" + _loc1_],2));
            _loc1_++;
         }
         m_txtVoteCnt = new F_label(m_content["fla_txtVoteCnt"]);
         m_btnVote = new F_button(m_content["fla_btnVote"]);
         m_btnVote.enabled = false;
         if(SportGameThirdControl.getInstance().nowStep != 4)
         {
            RegisterEvent();
         }
      }
      
      private function RegisterEvent() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 1;
         while(_loc1_ <= 7)
         {
            m_vecVote[_loc1_ - 1].addEventListener("click",OnGridVoteClicked);
            _loc1_++;
         }
         m_btnVote.addEventListener("click",OnBtnVoteClicked);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         m_resourceName = "SportGameThirdSoulStar";
         m_className = "SportGameThirdSoulStar_Mc";
      }
      
      override public function abs_update() : void
      {
         var _loc2_:int = 0;
         super.abs_update();
         if(SportGameThirdControl.getInstance().nowStep == 4)
         {
            m_btnVote.enabled = false;
         }
         else
         {
            m_btnVote.enabled = true;
         }
         m_txtVoteCnt.text = "剩余投票机会:" + String(SportGameThirdControl.getInstance().VoteCnt);
         var _loc1_:Array = SportGameThirdControl.getInstance().StarList;
         _loc2_ = 1;
         while(_loc2_ <= 3)
         {
            if(_loc1_ && _loc1_.length >= _loc2_)
            {
               m_vecStar[_loc2_ - 1].update(_loc1_[_loc2_ - 1]);
            }
            else
            {
               m_vecStar[_loc2_ - 1].clear();
            }
            _loc2_++;
         }
         var _loc3_:Array = SportGameThirdControl.getInstance().VoteList;
         _loc2_ = 1;
         while(_loc2_ <= 7)
         {
            if(_loc3_ && _loc3_.length >= _loc2_)
            {
               m_vecVote[_loc2_ - 1].update(_loc3_[_loc2_ - 1]);
            }
            else
            {
               m_vecVote[_loc2_ - 1].clear();
            }
            _loc2_++;
         }
      }
      
      private function OnGridVoteClicked(param1:MouseEvent) : void
      {
         if(SportGameThirdControl.getInstance().nowStep == 4)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("武运会决赛已结束，无法投票");
            return;
         }
         var _loc3_:F_absGridSoul = param1.target as F_absGridSoul;
         if(m_iSelect != 0)
         {
            m_vecVote[m_iSelect - 1].selected = false;
         }
         m_iSelect = _loc3_.m_slotId;
         var _loc2_:SoulSlotData = _loc3_.data as SoulSlotData;
         m_idSoul = _loc2_.itemId;
         m_vecVote[m_iSelect - 1].selected = true;
      }
      
      private function OnBtnVoteClicked(param1:MouseEvent) : void
      {
         var _loc3_:String = null;
         var _loc2_:PromptMsgCanCallBack = null;
         if(SportGameThirdControl.getInstance().nowStep == 4)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("武运会决赛已结束，无法投票");
            return;
         }
         if(!m_idSoul)
         {
            _loc3_ = "请选择需要投票的武魂";
            _loc2_ = new PromptMsgCanCallBack(_loc3_,"系统提示",3);
            _loc2_.yesLabel = "确认";
            PromptWindowControl.getInstance().prompt(_loc2_);
            return;
         }
         if(SportGameThirdControl.getInstance().VoteCnt <= 0)
         {
            _loc3_ = "今日投票次数已用完";
            _loc2_ = new PromptMsgCanCallBack(_loc3_,"系统提示",3);
            _loc2_.yesLabel = "确认";
            PromptWindowControl.getInstance().prompt(_loc2_);
            return;
         }
         SportSend.voteSoulStar(m_idSoul);
      }
   }
}

