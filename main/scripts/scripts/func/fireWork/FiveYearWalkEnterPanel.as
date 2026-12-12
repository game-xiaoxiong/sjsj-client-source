package func.fireWork
{
   import ui.commonComponent.CommonWindow;
   import uiComponent.tip.F_itemTip;
   
   public class FiveYearWalkEnterPanel extends CommonWindow
   {
      
      private var m_btnVec:Vector.<EnterItem>;
      
      private var m_tip:F_itemTip;
      
      public function FiveYearWalkEnterPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_btnVec = new Vector.<EnterItem>();
         _loc1_ = 0;
         while(_loc1_ < 6)
         {
            m_btnVec.push(new EnterItem(m_mainView["fla_btnItem" + _loc1_],_loc1_ + 1));
            _loc1_++;
         }
         m_tip = new F_itemTip(m_mainView["Fla_btnTip"]);
         m_tip.tipWidth = 420;
         m_tip.tipContent = "<font color=\'#00FF00\'>说明：</font>";
         m_tip.visible = false;
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "FiveYearWalkEnterPanel";
         mainViewClass = "SJ_FIVEYEAR_WALKENTER";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         update();
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         _loc1_ = 0;
         while(_loc1_ < 6)
         {
            m_btnVec[_loc1_].update();
            _loc1_++;
         }
      }
      
      public function updateRedPoint(param1:int, param2:int) : void
      {
         if(m_btnVec != null)
         {
            m_btnVec[param1 - 1].updateRedPoint(param1,param2);
         }
      }
   }
}

