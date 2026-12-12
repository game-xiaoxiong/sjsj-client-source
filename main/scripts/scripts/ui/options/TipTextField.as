package ui.options
{
   import control.tip.ITipControl;
   import control.tip.ITipable;
   import control.tip.TipControl;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.text.TextField;
   
   public class TipTextField extends TextField implements ITipable
   {
      
      private var m_tipControl:ITipControl;
      
      private var m_content:String;
      
      public function TipTextField()
      {
         super();
         this.init();
      }
      
      private function init() : void
      {
         this.m_tipControl = TipControl.getInstance();
         addEventListener("mouseOver",this.onMouseOverHandler);
         addEventListener("mouseOut",this.onMouseOutHandler);
      }
      
      private function onMouseOutHandler(param1:MouseEvent) : void
      {
         this.m_tipControl.hideTip();
      }
      
      private function onMouseOverHandler(param1:MouseEvent) : void
      {
         this.m_tipControl.showTip(this);
      }
      
      public function get tipWidth() : int
      {
         return 0;
      }
      
      public function get textXY() : Point
      {
         return new Point(10,5);
      }
      
      public function get tipContent() : String
      {
         return m_content;
      }
      
      public function get tipImgs() : Array
      {
         return null;
      }
      
      public function get target() : DisplayObject
      {
         return this;
      }
      
      public function get direction() : int
      {
         return 1;
      }
      
      public function get delay() : int
      {
         return 300;
      }
      
      public function get isDynamic() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
      }
      
      public function get tipType() : int
      {
         return 0;
      }
      
      public function settextcontent(param1:String) : void
      {
         this.m_content = param1;
      }
   }
}

