package func.sportGameThird.ui.subPage
{
   import flash.display.DisplayObjectContainer;
   import func.sportGameThird.SportGameThirdControl;
   import func.sportGameThird.ui.SportGameItemReward;
   import ui.commonComponent.CommonSubUI;
   import wx.core.UIComponent;
   
   public class SportGameSubReward extends CommonSubUI
   {
      
      private var m_rewardVec:Vector.<SportGameItemReward>;
      
      public function SportGameSubReward(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_rewardVec = new Vector.<SportGameItemReward>();
         _loc1_ = 1;
         while(_loc1_ <= 5)
         {
            m_rewardVec.push(new SportGameItemReward(m_content["fla_mcReward" + _loc1_],m_parentPanel,_loc1_));
            m_rewardVec[_loc1_ - 1].abs_update();
            _loc1_++;
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         m_resourceName = "SportGameThirdReward";
         m_className = "SportGameThirdReward_Mc";
      }
      
      override public function abs_update() : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         super.abs_update();
         var _loc1_:int = SportGameThirdControl.getInstance().dataNation.isNationRewarded;
         if(SportGameThirdControl.getInstance().nowStep == 4 && _loc1_ == 0)
         {
            _loc3_ = SportGameThirdControl.getInstance().m_FinalGrade;
            if(SportGameThirdControl.getInstance().rewardTage == false)
            {
               if(_loc3_ >= 700)
               {
                  m_rewardVec[SportGameThirdControl.getInstance().nowRewardStep - 1].SetVisible(true);
               }
               else
               {
                  m_rewardVec[4].SetVisible(true);
               }
            }
         }
         if(SportGameThirdControl.getInstance().rewardTage == true)
         {
         }
         if(SportGameThirdControl.getInstance().dataNation.isNationRewarded == 1)
         {
            _loc2_ = 0;
            while(_loc2_ < 5)
            {
               m_rewardVec[_loc2_].SetVisible(false);
               _loc2_++;
            }
         }
      }
   }
}

