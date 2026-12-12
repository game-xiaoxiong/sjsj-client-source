package func.solaTermGiftBag
{
   import control.TimeManage;
   import flash.display.MovieClip;
   import ui.commonComponent.CommonWindow;
   import uiComponent.text.F_label;
   
   public class SolaTermGiftBagPanel extends CommonWindow
   {
      
      private var m_txtDecs:F_label;
      
      private var m_txtTime:F_label;
      
      private var m_mcTitle:MovieClip;
      
      private var m_itemList:Vector.<SolaTermGiftBagItem>;
      
      public function SolaTermGiftBagPanel()
      {
         super();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "SolaTermGiftBag";
         mainViewClass = "SolaTermGiftBagPanel";
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_mcTitle = m_mainView["fla_mcTitle"];
         m_txtDecs = new F_label(m_mainView["fla_txtDecs"]);
         m_txtTime = new F_label(m_mainView["fla_txtTime"]);
         m_itemList = new Vector.<SolaTermGiftBagItem>();
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            m_itemList.push(new SolaTermGiftBagItem(m_mainView["fla_item" + _loc1_]));
            _loc1_++;
         }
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
      
      public function update() : void
      {
         var _loc2_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         m_mcTitle.gotoAndStop(SolaTermGiftBagControl.Id);
         m_txtDecs.text = SolaTermGiftBagControl.getInstance().Desc;
         m_txtTime.text = TimeManage.getInstance().getTimePoints(SolaTermGiftBagControl.getInstance().endTime);
         var _loc1_:Array = SolaTermGiftBagControl.getInstance().mallList;
         if(_loc1_.length > 0)
         {
            _loc2_ = 0;
            while(_loc2_ < 4)
            {
               m_itemList[_loc2_].upDate(_loc2_ + 1,_loc1_[_loc2_]);
               _loc2_++;
            }
         }
      }
   }
}

