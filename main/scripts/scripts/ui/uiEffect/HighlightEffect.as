package ui.uiEffect
{
   import cfg.Global;
   import flash.display.BitmapData;
   import flash.display.Shape;
   import flash.display.Sprite;
   
   public class HighlightEffect extends Sprite
   {
      
      private var m_shape:Shape;
      
      private var m_bitmapData:BitmapData;
      
      public function HighlightEffect()
      {
         super();
         this.m_shape = new Shape();
         addChild(this.m_shape);
      }
      
      public function updateHighlightEffect(param1:int) : void
      {
         var _loc2_:String = "";
         switch(param1 - 1)
         {
            case 0:
               _loc2_ = "SJ_Common_Role_Selected";
               break;
            case 1:
               _loc2_ = "SJ_Common_Role_Selected";
               break;
            case 2:
               _loc2_ = "SJ_Common_Role_Selected";
         }
         this.m_bitmapData = Global.g_ResourcesManager.getResForBitmap(_loc2_);
         this.m_shape.graphics.clear();
         this.m_shape.graphics.beginBitmapFill(this.m_bitmapData);
         this.m_shape.graphics.drawRect(0,0,this.m_bitmapData.width,this.m_bitmapData.height);
         this.m_shape.graphics.endFill();
         this.m_shape.x = 0 - this.m_shape.width / 2;
         this.m_shape.height = 0 - this.m_shape.height;
      }
   }
}

