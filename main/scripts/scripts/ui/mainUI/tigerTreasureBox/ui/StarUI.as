package ui.mainUI.tigerTreasureBox.ui
{
   import control.prompt.PromptWindowControl;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import ui.activity.PromptMsgCanCallBack;
   import ui.mainUI.tigerTreasureBox.TigerMachineModule;
   import ui.mainUI.tigerTreasureBox.data.TigerMachineData;
   import utils.CommonUtils;
   
   public class StarUI
   {
      
      private static const STAR_COUNT:int = 7;
      
      private var m_mcStarVec:Vector.<MovieClip>;
      
      private var m_mcPresentBox:MovieClip;
      
      private var m_content:MovieClip;
      
      private var m_preNum:int = 7;
      
      public function StarUI(param1:MovieClip)
      {
         var _loc2_:int = 0;
         super();
         this.m_content = param1;
         m_mcStarVec = new Vector.<MovieClip>();
         _loc2_ = 0;
         while(_loc2_ < 7)
         {
            m_mcStarVec.push(m_content["fla_mcStar" + (_loc2_ + 1)] as MovieClip);
            _loc2_++;
         }
         StarFlyAnimationMaker.g_starVec = m_mcStarVec;
         m_mcPresentBox = m_content["fla_mcPresentBox"] as MovieClip;
         m_mcPresentBox.buttonMode = true;
         m_mcPresentBox.addEventListener("click",onBoxClick);
      }
      
      protected function onBoxClick(param1:MouseEvent) : void
      {
         var _loc2_:int = TigerMachineData.getInstance().countSunceWeek;
         if(_loc2_ >= 7)
         {
            showGetPresentDialog();
         }
         else
         {
            showConfirmPresentDialog();
         }
      }
      
      private function showConfirmPresentDialog() : void
      {
         var _loc2_:String = null;
         var _loc1_:PromptMsgCanCallBack = null;
         _loc2_ = "每出现1个张辽头像获得1颗星星。\n每周集齐7颗星星即可兑换奖励，天天都要来抽奖哦！";
         _loc1_ = new PromptMsgCanCallBack(_loc2_,"每周礼盒",3,null);
         _loc1_.yesLabel = "确认";
         _loc1_.pustProp(TigerMachineData.getInstance().propRewardVec[11]);
         PromptWindowControl.getInstance().prompt(_loc1_);
      }
      
      private function showGetPresentDialog() : void
      {
         var _loc2_:String = null;
         var _loc1_:PromptMsgCanCallBack = null;
         _loc2_ = "每出现1个张辽头像获得1颗星星。\n每周集齐7颗星星即可兑换奖励，天天都要来抽奖哦！";
         _loc1_ = new PromptMsgCanCallBack(_loc2_,"每周礼盒",3,getThePresent);
         _loc1_.yesLabel = "领取";
         _loc1_.pustProp(TigerMachineData.getInstance().propRewardVec[11]);
         PromptWindowControl.getInstance().prompt(_loc1_);
      }
      
      private function getThePresent() : void
      {
         if(CommonUtils.checkBagEnoughWithNum(1,0))
         {
            TigerMachineModule.getInstance().requestCheskPack();
         }
      }
      
      public function init() : void
      {
         for each(var _loc1_:MovieClip in m_mcStarVec)
         {
            _loc1_.gotoAndStop(1);
         }
      }
      
      public function lightTheStars() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = TigerMachineData.getInstance().countSunceWeek;
         if(_loc1_ > 7)
         {
            _loc1_ = 7;
         }
         var _loc3_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < 7)
         {
            if(_loc2_ < _loc1_)
            {
               m_mcStarVec[_loc2_].gotoAndStop(2);
            }
            else
            {
               m_mcStarVec[_loc2_].gotoAndStop(1);
            }
            _loc2_++;
         }
         if(_loc1_ == 7)
         {
            m_mcPresentBox.gotoAndStop(2);
         }
         else
         {
            m_mcPresentBox.gotoAndStop(1);
         }
      }
      
      public function hidePresentBox() : void
      {
         m_mcPresentBox.visible = false;
      }
   }
}

