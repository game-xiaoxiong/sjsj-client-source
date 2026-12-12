package func.PKRace
{
   import cfg.Global;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import net.protocol.pkWheel.Send;
   import ui.commonComponent.CommonSubUI;
   import ui.prompt.PromptControl;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   import wx.core.UIComponent;
   
   public class PKRaceSoulVotePanel extends CommonSubUI
   {
      
      private var m_btnClose:SimpleButton;
      
      private var m_btnVote:SimpleButton;
      
      private var m_slotVec:Vector.<PKRaceSoulGrid>;
      
      private var m_banVec:Vector.<PKRaceBanSoulGrid>;
      
      private var m_voteVec:Vector.<PKRaceVoteGrid>;
      
      private var m_mcBanSoul:MovieClip;
      
      private var m_mcVoteSoul:MovieClip;
      
      private var m_txtTips:F_label;
      
      public function PKRaceSoulVotePanel(param1:DisplayObjectContainer, param2:UIComponent)
      {
         param1 = Global.g_ResourcesManager.getResForDisObj("SJ_PKRace_VotePanel") as MovieClip;
         super(param1,param2,0);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:PKRaceBanSoulGrid = null;
         var _loc3_:int = 0;
         var _loc4_:PKRaceVoteGrid = null;
         var _loc2_:int = 0;
         super.abs_initChildrenName();
         m_btnClose = m_content["fla_btnClose"];
         m_btnClose.addEventListener("click",onBtnCloseClicked);
         m_btnVote = m_content["fla_btnVote"];
         m_btnVote.addEventListener("click",onBtnVoteClicked);
         m_mcBanSoul = m_content["fla_mcBanSoul"] as MovieClip;
         m_mcVoteSoul = m_content["fla_mcVoteSoul"] as MovieClip;
         m_txtTips = new F_label(m_mcBanSoul["fla_txtTips"] as TextField);
         m_txtTips.visible = false;
         m_banVec = new Vector.<PKRaceBanSoulGrid>();
         _loc3_ = 1;
         while(_loc3_ <= 4)
         {
            _loc1_ = new PKRaceBanSoulGrid(m_mcBanSoul["fla_mcSoul" + _loc3_]);
            m_banVec.push(_loc1_);
            _loc3_++;
         }
         m_voteVec = new Vector.<PKRaceVoteGrid>();
         _loc2_ = 1;
         while(_loc2_ <= 20)
         {
            _loc4_ = new PKRaceVoteGrid(m_mcVoteSoul["fla_mcSoul" + _loc2_],2);
            m_voteVec.push(_loc4_);
            _loc2_++;
         }
         resetAfterLoad();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         m_resourceName = "PKRace_RES";
         m_className = "SJ_PKRace_VotePanel";
      }
      
      private function onBtnCloseClicked(param1:MouseEvent) : void
      {
         this.visible = false;
      }
      
      private function onBtnVoteClicked(param1:MouseEvent) : void
      {
         if(PKRaceControl.getInstance().channel == 2)
         {
            if(PKRaceControl.getInstance().pkMyVoteList.length == 3)
            {
               PromptControl.getInstance().autoDestroyText("本周已参加过投票了");
               return;
            }
            if(PKRaceControl.getInstance().currStage != 1)
            {
               PromptControl.getInstance().autoDestroyText("报名阶段才可以参加投票");
               return;
            }
            if(PKRaceControl.getInstance().pkSelectVoteList.length != 3)
            {
               PromptControl.getInstance().autoDestroyText("请先选择3个武魂进行投票");
               return;
            }
            Send.sendVotePKModeBanSoul(PKRaceControl.getInstance().pkSelectVoteList);
         }
         else
         {
            if(PKRaceControl.getInstance().totalCount == 0)
            {
               PromptControl.getInstance().autoDestroyText("需要参加过三军对垒才可以进行投票");
               return;
            }
            if(PKRaceControl.getInstance().checkVoted())
            {
               PromptControl.getInstance().autoDestroyText("本周已参加过投票了");
               return;
            }
            if(PKRaceControl.getInstance().selectVoteList.length != 3)
            {
               PromptControl.getInstance().autoDestroyText("请先选择3个武魂进行投票");
               return;
            }
            Send.sendVoteBanSoul(PKRaceControl.getInstance().selectVoteList);
         }
      }
      
      public function refresh() : void
      {
         var _loc1_:Boolean = !PKRaceControl.getInstance().checkVoted();
         m_btnVote.enabled = _loc1_;
         if(_loc1_)
         {
            m_btnVote.filters = [];
         }
         else
         {
            m_btnVote.filters = ColorTool.FILTER_GREY_COLOR;
         }
         refreshBanData();
         refreshVoteData();
      }
      
      public function refreshBanData() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Array = PKRaceControl.getInstance().banSoulList;
         if(PKRaceControl.getInstance().channel == 2)
         {
            _loc1_ = PKRaceControl.getInstance().pkBanSoulList;
         }
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            if(_loc1_[_loc2_])
            {
               m_banVec[_loc2_].setData(_loc1_[_loc2_][0],getTimeDesc(_loc1_[_loc2_][1]));
            }
            else
            {
               m_banVec[_loc2_].clear();
            }
            _loc2_++;
         }
         m_txtTips.visible = PKRaceControl.getInstance().channel == 2 && PKRaceControl.getInstance().currStage == 1;
      }
      
      public function getTimeDesc(param1:int) : String
      {
         var _loc3_:String = "武魂禁用截止时间:";
         var _loc2_:Date = new Date(param1 * 1000);
         return _loc3_ + (_loc2_.month + 1).toString() + "月" + _loc2_.date.toString() + "日";
      }
      
      public function refreshVoteData() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Array = PKRaceControl.getInstance().voteSoulList;
         if(PKRaceControl.getInstance().channel == 2)
         {
            _loc1_ = PKRaceControl.getInstance().pkVoteSoulList;
         }
         _loc2_ = 0;
         while(_loc2_ < 20)
         {
            if(_loc1_[_loc2_])
            {
               m_voteVec[_loc2_].setData(_loc1_[_loc2_][0],_loc1_[_loc2_][1]);
            }
            else
            {
               m_voteVec[_loc2_].clear();
            }
            _loc2_++;
         }
      }
   }
}

