package func.springGPReward
{
   import control.gp.GPControl;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_button;
   import uiComponent.button.F_tabBar;
   import uiComponent.text.F_label;
   import wx.events.ItemClickEvent;
   
   public class SpringGPRewardPanel extends CommonWindow
   {
      
      private static const ITEM_COUNT:int = 4;
      
      private var m_rewardItemVec:Vector.<SpringGPRewardItem>;
      
      private var m_btnMall:F_button;
      
      private var m_btnGP:F_button;
      
      private var m_tabBar:F_tabBar;
      
      private var m_mcMale:MovieClip;
      
      private var m_mcFemale:MovieClip;
      
      private var m_textGPMonth:F_label;
      
      private var m_textGold:F_label;
      
      public function SpringGPRewardPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_btnMall = new F_button(m_mainView["fla_btnMall"] as SimpleButton);
         m_btnGP = new F_button(m_mainView["fla_btnGP"] as SimpleButton);
         m_tabBar = new F_tabBar();
         m_tabBar.pushButton(new F_button(m_mainView["fla_btnMale"] as SimpleButton));
         m_tabBar.pushButton(new F_button(m_mainView["fla_btnFemale"] as SimpleButton));
         m_mcMale = m_mainView["fla_mcMale"] as MovieClip;
         m_mcFemale = m_mainView["fla_mcFemale"] as MovieClip;
         m_rewardItemVec = new Vector.<SpringGPRewardItem>();
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            m_rewardItemVec.push(new SpringGPRewardItem(m_mainView["fla_mcReward" + (_loc1_ + 1)] as MovieClip,this,_loc1_ + 1));
            _loc1_++;
         }
         m_textGPMonth = new F_label(m_mainView["fla_textGPMonth"] as TextField);
         m_textGold = new F_label(m_mainView["fla_textGold"] as TextField);
         m_btnGP.addEventListener("click",onGoGP);
         m_btnMall.addEventListener("click",onGoMall);
         m_tabBar.addEventListener("itemClick",onItemClick);
         m_tabBar.selectIndex = 1;
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         switch(int(param1.index) - 1)
         {
            case 0:
               m_mcMale.visible = true;
               m_mcFemale.visible = false;
               break;
            case 1:
               m_mcFemale.visible = true;
               m_mcMale.visible = false;
         }
      }
      
      private function onGoGP(param1:MouseEvent) : void
      {
         GPControl.getInstance().openQuickPayPanel();
      }
      
      private function onGoMall(param1:MouseEvent) : void
      {
         SpringGPRewardControl.getInstance().openToMall();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "SpringGPReward";
         mainViewClass = "SpringGPPanel_MainView_Mc";
         hasMask = true;
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
         this.update();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         this.update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         this.update();
      }
      
      private function update() : void
      {
         var _loc2_:int = 0;
         var _loc1_:SpringGPRewardData = SpringGPRewardControl.getInstance().rewardData;
         m_textGPMonth.text = _loc1_.month.toString();
         m_textGold.text = _loc1_.gold.toString();
         _loc2_ = 0;
         while(_loc2_ < m_rewardItemVec.length)
         {
            m_rewardItemVec[_loc2_].update(_loc1_.stateArr);
            _loc2_++;
         }
      }
   }
}

