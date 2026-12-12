package uiComponent.button
{
   import flash.display.SimpleButton;
   import uiComponent.tip.F_itemTip;
   
   public class F_buttonWithTip extends F_button
   {
      
      protected var m_tip:F_itemTip;
      
      public function F_buttonWithTip(param1:SimpleButton)
      {
         super(param1);
         this.m_tip = new F_itemTip(param1);
      }
      
      public function setTipXY(param1:int, param2:int) : void
      {
         this.m_tip.setTipXY(param1,param2);
      }
      
      public function set tipContent(param1:String) : void
      {
         this.m_tip.tipContent = param1;
      }
      
      public function get tipContent() : String
      {
         return this.m_tip.tipContent;
      }
   }
}

