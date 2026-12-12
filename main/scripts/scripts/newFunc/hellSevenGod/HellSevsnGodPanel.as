package newFunc.hellSevenGod
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.lanternsFestival.LanternsCityExchangeControl;
   import module.StaticModule;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import ui.story.NewStoryModule;
   import uiComponent.button.F_button;
   
   public class HellSevsnGodPanel extends CommonWindow
   {
      
      private var m_activityBtnVec:Vector.<F_button> = new Vector.<F_button>();
      
      private var m_btnBigReward:F_button;
      
      private var m_btnOther:F_button;
      
      private var m_funcBtnVec:Vector.<SimpleButton> = new Vector.<SimpleButton>();
      
      private var m_show:Boolean = true;
      
      public function HellSevsnGodPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc1_:F_button = null;
         super.abs_initChildrenName();
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            m_funcBtnVec.push(m_mainView["fla_btnFunc" + (_loc2_ + 1)]);
            m_funcBtnVec[_loc2_].addEventListener("click",onMouseClick);
            _loc2_++;
         }
         _loc3_ = 0;
         while(_loc3_ < 7)
         {
            _loc1_ = new F_button(m_mainView["fla_btnProtect" + _loc3_]);
            m_activityBtnVec.push(_loc1_);
            m_activityBtnVec[_loc3_].addEventListener("click",onActivityClick);
            m_activityBtnVec[_loc3_].addEventListener("mouseOver",onWaitingMouseOver);
            m_activityBtnVec[_loc3_].addEventListener("mouseOut",onWaitingMouseOut);
            _loc3_++;
         }
         m_btnBigReward = new F_button(m_mainView["fla_mcbigGet"]);
         m_btnBigReward.addEventListener("click",onBigRewardClick);
         m_btnOther = new F_button(m_mainView["fla_btnOther"]);
         m_btnOther.addEventListener("click",onOtherClick);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "HellSevenGod";
         mainViewClass = "HellSevenGod_Mainview_Mc";
      }
      
      protected function onActivityClick(param1:MouseEvent) : void
      {
         var _loc2_:int = m_activityBtnVec.indexOf(F_button(param1.currentTarget));
         if(HellSeventGodControl.getInstance().cheakOpenProtecter(_loc2_) >= 1)
         {
            HellSeventGodControl.getInstance().m_curProtect = _loc2_ + 1;
            HellSeventGodControl.getInstance().openProtectPanel();
            HellSeventGodControl.getInstance().updateProtectPanel();
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("暂未激活,无法开启");
         }
      }
      
      protected function onMouseClick(param1:MouseEvent) : void
      {
         switch(param1.currentTarget as SimpleButton)
         {
            case m_funcBtnVec[0]:
               HellSeventGodControl.getInstance().openTaskPanel();
               break;
            case m_funcBtnVec[1]:
               LanternsCityExchangeControl.getInstance().openExchangePanel();
               break;
            case m_funcBtnVec[2]:
               StaticModule.BackPackModule.openOrClosePanel();
         }
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
         update();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         update();
      }
      
      private function onBigRewardClick(param1:MouseEvent) : void
      {
         if(HellSeventGodControl.getInstance().checkCanGetBigReward())
         {
            HellSevenGodSend.requestBigtReward();
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("未激活所有保护神,无法领取");
         }
      }
      
      private function onOtherClick(param1:MouseEvent) : void
      {
         if(HellSeventGodControl.getInstance().bigRewardStatus > 0)
         {
            HellSeventGodControl.getInstance().m_curProtect = 8;
            HellSeventGodControl.getInstance().openProtectPanel();
            HellSeventGodControl.getInstance().updateProtectPanel();
         }
      }
      
      private function onWaitingMouseOut(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < 7)
         {
            m_activityBtnVec[_loc2_].keepOneState(HellSeventGodControl.getInstance().cheakOpenProtecter(_loc2_));
            _loc2_++;
         }
      }
      
      private function onWaitingMouseOver(param1:MouseEvent) : void
      {
         var _loc2_:int = m_activityBtnVec.indexOf(F_button(param1.currentTarget));
         var _loc3_:int = HellSeventGodControl.getInstance().cheakOpenProtecter(_loc2_);
         if(_loc3_ == 1)
         {
            m_activityBtnVec[_loc2_].keepOneState(-1);
         }
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         _loc1_ = 0;
         while(_loc1_ < 7)
         {
            m_activityBtnVec[_loc1_].keepOneState(HellSeventGodControl.getInstance().cheakOpenProtecter(_loc1_));
            _loc1_++;
         }
         if(HellSeventGodControl.getInstance().bigRewardStatus > 0)
         {
            m_btnBigReward.visible = false;
            m_btnOther.visible = true;
         }
         else
         {
            m_btnBigReward.visible = true;
            m_btnOther.visible = false;
         }
         if(m_show == true && HellSeventGodControl.getInstance().activityPoint == 0)
         {
            m_show = false;
            NewStoryModule.getInstance().startStory(500089);
         }
      }
   }
}

