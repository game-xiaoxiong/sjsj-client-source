package func.springGPReward
{
   import control.gp.GPControl;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.mallActivity.MallMainViewControl;
   import net.protocol.activity.Send;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   
   public class GPReward_Diaochan extends CommonWindow
   {
      
      private static const ITEM_COUNT:int = 6;
      
      private var m_rewardItemVec:Vector.<SpringGPRewardItem>;
      
      private var m_btnMall:F_button;
      
      private var m_btnGP:F_button;
      
      private var m_textGPMonth:F_label;
      
      private var m_textGold:F_label;
      
      private var m_btnOpenNext:SimpleButton;
      
      public function GPReward_Diaochan(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_rewardItemVec = new Vector.<SpringGPRewardItem>();
         _loc1_ = 0;
         while(_loc1_ < SpringGPRewardControl.getInstance().configLength)
         {
            m_rewardItemVec.push(new SpringGPRewardItem(m_mainView["fla_mcItem" + (_loc1_ + 1)],this,_loc1_ + 1));
            _loc1_++;
         }
         m_textGold = new F_label(m_mainView["fla_txtGold"] as TextField);
         m_textGold.text = "0";
         m_btnOpenNext = m_mainView["fla_btnOpenNext"] as SimpleButton;
         m_btnOpenNext.addEventListener("click",openNextClick);
         m_btnOpenNext.visible = false;
      }
      
      private function openNextClick(param1:MouseEvent) : void
      {
         Send.requestOpenNextGPRewardData();
      }
      
      private function onGoGP(param1:MouseEvent) : void
      {
         GPControl.getInstance().openQuickPayPanel();
      }
      
      private function onGoMall(param1:MouseEvent) : void
      {
         MallMainViewControl.getInstance().openMallMainView();
      }
      
      override protected function abs_initClassName() : void
      {
         if(!m_mainView)
         {
            resourceName = "SpringGPReward";
            mainViewClass = "SpringGPPanel_DiaoChan_Mc";
         }
         else
         {
            this.onLoadingCompleted();
         }
         hasMask = true;
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         var _loc2_:int = 0;
         super.updateWhenMainDataChange();
         var _loc1_:SpringGPRewardData = SpringGPRewardControl.getInstance().rewardData;
         m_textGold.text = _loc1_.gold.toString();
         _loc2_ = 0;
         while(_loc2_ < m_rewardItemVec.length)
         {
            m_rewardItemVec[_loc2_].update(_loc1_.stateArr);
            if(_loc1_.opneNext == 1)
            {
               m_rewardItemVec[_loc2_].visible = _loc2_ > 5;
            }
            else
            {
               m_rewardItemVec[_loc2_].visible = _loc2_ < 6;
            }
            _loc2_++;
         }
         this.m_btnOpenNext.visible = _loc1_.opneNext == 0 && this.checkShowOpenNext(_loc1_.stateArr);
      }
      
      private function checkShowOpenNext(param1:Array) : Boolean
      {
         var _loc2_:int = 0;
         _loc2_ = 1;
         while(_loc2_ < 7)
         {
            if(param1[_loc2_] != 2)
            {
               return false;
            }
            _loc2_++;
         }
         return true;
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
      }
      
      public function forceToUpdate() : void
      {
         updateWhenMainDataChange();
      }
   }
}

