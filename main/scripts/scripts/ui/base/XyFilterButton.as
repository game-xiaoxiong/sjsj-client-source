package ui.base
{
   import cfg.Global;
   import control.tip.ITipable;
   import control.tip.TipControl;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import ui.skin.SkinFactory;
   import wx.component.GraphicButton;
   import wx.core.EdgeMetrics;
   
   public class XyFilterButton extends GraphicButton implements ITipable
   {
      
      private var m_bitmapName:String;
      
      public var tip:String = "";
      
      public function XyFilterButton(param1:String)
      {
         super();
         m_bitmapName = param1;
         buttonMode = true;
         init();
      }
      
      private function init() : void
      {
         var _loc3_:EdgeMetrics = new EdgeMetrics(0,0,0,0);
         var _loc1_:BitmapData = Global.g_ResourcesManager.getResForBitmap(m_bitmapName);
         var _loc2_:Bitmap = new Bitmap(_loc1_);
         skin = SkinFactory.createFilterGraphicButtonSkin(_loc3_,_loc2_);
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
      
      public function refresh(param1:int) : void
      {
      }
      
      public function get tipWidth() : int
      {
         return 0;
      }
      
      public function get textXY() : Point
      {
         return new Point(7,7);
      }
      
      public function get tipContent() : String
      {
         return this.tip;
      }
      
      public function get tipImgs() : Array
      {
         return null;
      }
      
      public function get target() : DisplayObject
      {
         return null;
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
      
      public function get tipType() : int
      {
         return 0;
      }
   }
}

