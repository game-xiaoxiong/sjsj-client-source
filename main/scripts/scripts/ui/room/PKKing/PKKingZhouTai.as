package ui.room.PKKing
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.prompt.PromptControl;
   import ui.room.PKKing.ui.FightProgressUI;
   import ui.room.PKKing.ui.SoulMaskUI;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   import utils.CommonUtils;
   
   public class PKKingZhouTai
   {
      
      private static const REWARD_GET:int = 1;
      
      private static const REWARD_CANNOT:int = 2;
      
      private static const REWARD_ENABLE:int = 3;
      
      private var m_mcView:MovieClip;
      
      private var m_parentPanel:PKKingPanel;
      
      private var m_mcIsFightFull:MovieClip;
      
      private var m_mcProgress:FightProgressUI;
      
      private var m_soulMaskUI:SoulMaskUI;
      
      private var m_btnGetSoul:SimpleButton;
      
      private var m_mcRewarded:MovieClip;
      
      private var m_funcData:PKKingSoulData;
      
      private var m_PKValues:Vector.<F_label>;
      
      private var m_pkModeBtnVec:Vector.<SimpleButton>;
      
      public function PKKingZhouTai(param1:MovieClip, param2:PKKingPanel)
      {
         super();
         m_mcView = param1;
         m_parentPanel = param2;
         initView();
      }
      
      private function initView() : void
      {
         var _loc1_:int = 0;
         m_funcData = PKKingControl.getInstance().soulFuncData;
         var _loc2_:MovieClip = m_mcView;
         m_mcIsFightFull = _loc2_["fla_mcIsFull"];
         m_mcProgress = new FightProgressUI(_loc2_["fla_mcProgress"],m_parentPanel,0);
         m_soulMaskUI = new SoulMaskUI(_loc2_["fla_mcSoulMask"],m_parentPanel,0);
         m_btnGetSoul = _loc2_["fla_btnGetSoul"];
         if(PKKingControl.getInstance().IS_SHOW)
         {
            m_btnGetSoul.addEventListener("click",onGetSoulClick);
         }
         m_mcRewarded = _loc2_["fla_mcRewarded"];
         m_PKValues = new Vector.<F_label>();
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            m_PKValues.push(new F_label(m_mcView["fla_txtShuZi" + _loc1_.toString()]));
            m_PKValues[_loc1_].text = "0";
            _loc1_++;
         }
         updateSoulMask();
      }
      
      protected function onGetSoulClick(param1:MouseEvent) : void
      {
         if(!PKKingControl.getInstance().IS_SHOW)
         {
            return;
         }
         if(CommonUtils.checkBagEnoughWithNum(1,0))
         {
            switch(getRewardStatus() - 1)
            {
               case 1:
                  PromptControl.getInstance().autoDestroyText("战意不够");
                  break;
               case 2:
                  if(CommonUtils.checkBagEnoughWithNum(1,0))
                  {
                     PKKingControl.getInstance().requestSoulReward();
                  }
            }
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("背包满");
         }
      }
      
      public function getRewardStatus() : int
      {
         if(m_funcData.isSoulReward)
         {
            return 1;
         }
         if(m_funcData.fightWill >= 100)
         {
            return 3;
         }
         return 2;
      }
      
      public function updateSoulMask() : void
      {
         if(PKKingControl.getInstance().IS_SHOW)
         {
            m_mcView.visible = false;
            return;
         }
         m_mcView.visible = true;
         m_mcProgress.abs_update();
         m_mcIsFightFull.visible = PKKingControl.getInstance().soulFuncData.pkTimeToday >= 10;
         m_soulMaskUI.abs_update();
         switch(getRewardStatus() - 1)
         {
            case 0:
               m_btnGetSoul.filters = ColorTool.FILTER_GREY_COLOR;
               m_mcRewarded.visible = true;
               break;
            case 1:
               m_btnGetSoul.filters = ColorTool.FILTER_GREY_COLOR;
               m_mcRewarded.visible = false;
               break;
            case 2:
               m_btnGetSoul.filters = [];
               m_mcRewarded.visible = false;
         }
         m_PKValues[0].visible = false;
         m_PKValues[0].visible = "";
         if(PKKingData.todayJoinNum >= 10)
         {
            m_PKValues[1].htmlText = "<font color=\'#00ff00\'>" + PKKingData.todayJoinNum.toString() + "/10</font>";
         }
         else
         {
            m_PKValues[1].htmlText = PKKingData.todayJoinNum.toString() + "/10";
         }
         m_PKValues[2].text = PKKingData.integral.toString();
         m_PKValues[3].text = PKKingData.todayIntegral.toString();
      }
   }
}

