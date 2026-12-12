package func.pumpkinCity.ui.flower
{
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import func.pumpkinCity.PumpkinCityModule;
   import func.pumpkinCity.data.PumpkinCityData;
   import ui.commonComponent.CommonWindow;
   import uiComponent.text.F_label;
   import utils.DisplayObjectUtils;
   
   public class FlowerPanel extends CommonWindow
   {
      
      private var m_txtLeaveFlower:F_label;
      
      private var m_txtNextFlowerNum:F_label;
      
      private var m_funcData:PumpkinCityData;
      
      private var m_flowerItemVec:Vector.<FlowerItem> = new Vector.<FlowerItem>();
      
      private var m_rewardItemVec:Vector.<FlowerRewardItem> = new Vector.<FlowerRewardItem>();
      
      private var m_mcYanhua:MovieClip;
      
      public function FlowerPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         super.abs_initChildrenName();
         m_txtLeaveFlower = new F_label(m_mainView["fla_txtLeaveVote"]);
         m_txtNextFlowerNum = new F_label(m_mainView["fla_txtNextFlower"]);
         m_funcData = PumpkinCityModule.getInstance().getFuncData();
         m_mcYanhua = m_mainView["fla_mcYanhua"];
         m_mcYanhua.visible = true;
         _loc1_ = 1;
         while(_loc1_ <= 4)
         {
            m_flowerItemVec.push(new FlowerItem(m_mainView["fla_mcFlowerItem" + _loc1_],_loc1_));
            _loc1_++;
         }
         _loc2_ = 1;
         while(_loc2_ <= 8)
         {
            m_rewardItemVec.push(new FlowerRewardItem(m_mainView["fla_mcReward" + _loc2_],_loc2_));
            _loc2_++;
         }
         pushMovingObject(m_mcYanhua);
      }
      
      protected function onYanhua(param1:Event) : void
      {
         var _loc2_:MovieClip = param1.currentTarget as MovieClip;
         if(_loc2_.currentFrame == _loc2_.totalFrames)
         {
            DisplayObjectUtils.stopMovieClip(_loc2_);
            _loc2_.removeEventListener("enterFrame",onYanhua);
            _loc2_.visible = false;
         }
      }
      
      protected function onInfoClick(param1:MouseEvent) : void
      {
         PumpkinCityModule.getInstance().openTitleIntroduction();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "GhostKingFlower";
         mainViewClass = "GhostKingFlower_MainView_Mc";
      }
      
      override public function show() : void
      {
         super.show();
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
         this.x = 74;
         this.y = 18;
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         updateUpPart();
         updateFlowerItem();
         updateFlowerRewardItem();
         updateRewardShow();
      }
      
      private function updateRewardShow() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 1;
         while(_loc1_ <= 8)
         {
            if(m_funcData.flowerRewardInfo[_loc1_] == 1 && m_funcData.flowerRewardInfo[_loc1_ + 1] == 1)
            {
               m_rewardItemVec[_loc1_ - 1].disapear();
               m_rewardItemVec[_loc1_].disapear();
            }
            else
            {
               m_rewardItemVec[_loc1_ - 1].visible = true;
               m_rewardItemVec[_loc1_].visible = true;
            }
            _loc1_ += 2;
         }
      }
      
      private function updateFlowerRewardItem() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 8)
         {
            m_rewardItemVec[_loc1_].update();
            _loc1_++;
         }
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
      }
      
      override public function windowClose() : void
      {
         super.windowClose();
      }
      
      private function updateUpPart() : void
      {
         m_txtLeaveFlower.text = m_funcData.leaveVoteTime.toString();
         if(m_funcData.nextLevelDataItem.id == 13)
         {
            m_txtNextFlowerNum.text = "12";
         }
         else
         {
            m_txtNextFlowerNum.text = m_funcData.curLevelDataItem.voteNum.toString();
         }
      }
      
      private function updateFlowerItem() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < m_flowerItemVec.length)
         {
            m_flowerItemVec[_loc1_].update();
            _loc1_++;
         }
      }
      
      public function updateAfterSuccess(param1:Boolean, param2:int) : void
      {
         m_flowerItemVec[param2 - 1].afterSuccess(param1);
      }
   }
}

