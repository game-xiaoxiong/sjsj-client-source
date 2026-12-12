package ui.base
{
   import control.tip.ITipable;
   import control.tip.TipControl;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import ui.skin.ButtonSkin;
   import wx.component.Button;
   
   public class XyTextButton extends Button implements ITipable
   {
      
      private var m_tipText:String = "";
      
      public function XyTextButton()
      {
         super();
         this.init();
      }
      
      protected function init() : void
      {
         skin = ButtonSkin;
         textColor = 16777215;
         textSelectedColor = 16777215;
         textRollOverColor = 16777215;
         buttonMode = true;
         m_label.bold = true;
         m_label.fontSize = 14;
      }
      
      override protected function mouseOverHandler(param1:MouseEvent) : void
      {
         super.mouseOverHandler(param1);
         TipControl.getInstance().showTip(this);
      }
      
      override protected function mouseOutHandler(param1:MouseEvent) : void
      {
         super.mouseOutHandler(param1);
         TipControl.getInstance().hideTip();
      }
      
      public function get tipWidth() : int
      {
         return 0;
      }
      
      public function get textXY() : Point
      {
         return null;
      }
      
      public function get tipContent() : String
      {
         return this.m_tipText;
      }
      
      public function set tipContent(param1:String) : void
      {
         this.m_tipText = param1;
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
   }
}

