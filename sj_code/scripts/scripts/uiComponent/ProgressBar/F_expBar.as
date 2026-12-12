package uiComponent.ProgressBar
{
   import cfg.Global;
   import flash.display.BitmapData;
   import flash.display.Shape;
   
   public class F_expBar extends Shape
   {
      
      private var m_bitmapData:BitmapData;
      
      private var m_nowValue:int;
      
      private var m_bitmapName:String;
      
      public function F_expBar(param1:BitmapData)
      {
         super();
         this.m_bitmapData = param1;
         if(!this.m_bitmapData)
         {
            throw Error("不能用空的bitmap作为经验条");
         }
         this.drawBitmap();
      }
      
      public function getBitmapData(param1:String) : void
      {
         var _loc2_:BitmapData = null;
         if(this.m_bitmapName != param1)
         {
            _loc2_ = Global.g_ResourcesManager.namespace1::getResForBitmap(param1);
            if(Boolean(_loc2_))
            {
               this.m_bitmapData = _loc2_;
               this.m_bitmapName = param1;
               this.drawBitmap();
            }
         }
      }
      
      private function drawBitmap() : void
      {
         graphics.clear();
         graphics.beginBitmapFill(this.m_bitmapData);
         graphics.drawRect(0,0,this.m_bitmapData.width * this.m_nowValue / 100,this.m_bitmapData.height);
      }
      
      public function set nowValue(param1:int) : void
      {
         if(param1 > 100)
         {
            param1 = 100;
         }
         if(this.m_nowValue == param1)
         {
            return;
         }
         this.m_nowValue = param1;
         this.drawBitmap();
      }
   }
}

namespace namespace1 = "control.load:IBitmapDataHolder";
