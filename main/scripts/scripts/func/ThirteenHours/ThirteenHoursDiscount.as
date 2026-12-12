package func.ThirteenHours
{
   import flash.display.MovieClip;
   import ui.commonComponent.CommonWindow;
   
   public class ThirteenHoursDiscount extends CommonWindow
   {
      
      private var m_resurceName:String = "";
      
      private var m_mainViewClass:String = "";
      
      private var m_event:String = "";
      
      private var m_discountVec:Vector.<DiscountItem>;
      
      public function ThirteenHoursDiscount()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_discountVec = new Vector.<DiscountItem>();
         while(_loc1_ < 3)
         {
            m_discountVec.push(new DiscountItem(m_mainView["fla_mcDiscount" + (_loc1_ + 1)] as MovieClip,_loc1_ + 1));
            _loc1_++;
         }
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         while(_loc1_ < 3)
         {
            m_discountVec[_loc1_].setEvent(m_event);
            m_discountVec[_loc1_].update();
            _loc1_++;
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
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
      
      public function setResource(param1:String, param2:String, param3:String) : void
      {
         resourceName = param1;
         mainViewClass = param2;
         m_event = param3;
      }
   }
}

