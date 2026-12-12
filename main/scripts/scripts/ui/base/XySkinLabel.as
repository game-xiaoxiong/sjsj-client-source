package ui.base
{
   import control.tip.ITipable;
   import flash.display.DisplayObject;
   import flash.geom.Point;
   import ui.skin.TextInputSkin;
   import wx.component.Label;
   
   public class XySkinLabel extends Label implements ITipable
   {
      
      private var m_tip:String;
      
      public function XySkinLabel()
      {
         super();
         this.init();
      }
      
      private function init() : void
      {
         skin = TextInputSkin;
         fontColor = 16777215;
         autoSize = false;
      }
      
      public function get tipWidth() : int
      {
         return 0;
      }
      
      public function get textXY() : Point
      {
         return null;
      }
      
      public function set tipContent(param1:String) : void
      {
         this.m_tip = param1;
      }
      
      public function get tipContent() : String
      {
         if(!this.m_tip)
         {
            this.m_tip = "";
         }
         return this.m_tip;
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
         return 0;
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

