package wx.component
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class SimpleTabBar extends Sprite
   {
      
      private var m_curState:String;
      
      private var m_curSelectButton:Button;
      
      public function SimpleTabBar()
      {
         super();
      }
      
      public function set curSelectButton(param1:Button) : void
      {
         this.m_curSelectButton = param1;
         this.m_curSelectButton.selected = true;
      }
      
      public function setButtons(param1:Array) : void
      {
         var _loc2_:int = 0;
         while(_loc2_ < param1.length)
         {
            param1[_loc2_].addEventListener(MouseEvent.CLICK,this.onMouseSelect);
            _loc2_++;
         }
      }
      
      private function onMouseSelect(param1:MouseEvent) : void
      {
         if(Boolean(this.m_curSelectButton) && this.m_curSelectButton != param1.target)
         {
            this.m_curSelectButton.selected = false;
         }
         if(param1.target is Button)
         {
            this.m_curSelectButton = param1.target as Button;
         }
         this.m_curSelectButton.selected = true;
      }
   }
}

