package func.chuoPaoPao.ui
{
   import flash.text.TextField;
   import func.chuoPaoPao.ChuoPaoPaoControl;
   import ui.commonComponent.CommonWindow;
   
   public class PaoPaoResultPanel extends CommonWindow
   {
      
      private var m_itemRewardVec:Vector.<PaoPaoRewardItem> = new Vector.<PaoPaoRewardItem>();
      
      private var m_txtNextTime:TextField;
      
      public function PaoPaoResultPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         _loc1_ = 1;
         while(_loc1_ <= 9)
         {
            m_itemRewardVec.push(new PaoPaoRewardItem(m_mainView["fla_getReward" + _loc1_],_loc1_));
            _loc1_++;
         }
         m_txtNextTime = m_mainView["fla_txtNextTime"];
         m_txtNextTime.visible = false;
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "ChuoPaoPao";
         mainViewClass = "ChuoPaoPao_Result_Mc";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         var _loc2_:Number = NaN;
         var _loc1_:Date = null;
         super.updateWhenShow();
         updateRewardItems();
         if(ChuoPaoPaoControl.getInstance().checkPlayed())
         {
            m_txtNextTime.text = " 明天 ";
         }
         else
         {
            _loc2_ = ChuoPaoPaoControl.getInstance().funcData.startStamp;
            _loc1_ = new Date(_loc2_);
            m_txtNextTime.text = " 今天 " + _loc1_.hours + ":" + _loc1_.minutes + ":" + _loc1_.seconds;
         }
      }
      
      private function updateRewardItems() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 1;
         while(_loc1_ <= 9)
         {
            m_itemRewardVec[_loc1_ - 1].update(true);
            _loc1_++;
         }
      }
      
      override public function windowClose() : void
      {
         ChuoPaoPaoControl.getInstance().closePanel();
         super.windowClose();
      }
   }
}

