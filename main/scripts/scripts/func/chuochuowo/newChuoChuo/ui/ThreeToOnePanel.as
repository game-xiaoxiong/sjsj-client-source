package func.chuochuowo.newChuoChuo.ui
{
   import ui.commonComponent.CommonWindow;
   
   public class ThreeToOnePanel extends CommonWindow
   {
      
      private var m_itemVec:Vector.<ThreeToOneSelectItem> = new Vector.<ThreeToOneSelectItem>();
      
      public function ThreeToOnePanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         _loc1_ = 1;
         while(_loc1_ <= 3)
         {
            m_itemVec.push(new ThreeToOneSelectItem(m_mainView["fla_mcSelectItem" + _loc1_],_loc1_));
            _loc1_++;
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "ExchangePanel";
         mainViewClass = "ExchangePanel_ThreeToOne";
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
         super.updateWhenShow();
      }
   }
}

