package boss.animation
{
   import cfg.Global;
   import flash.display.Bitmap;
   
   public class SpriterBitmap extends Bitmap
   {
      
      private var m_bitName:String;
      
      private var m_type:int;
      
      public function SpriterBitmap()
      {
         super();
      }
      
      public function getBitmapData(param1:String, param2:int = 1) : void
      {
         if(param1 == this.resName)
         {
            return;
         }
         this.m_bitName = param1;
         this.m_type = param2;
         this.bitmapData = Global.g_ResourcesManager.namespace1::getResForBitmap(param1,param2);
      }
      
      public function regetBitmapData() : void
      {
         this.bitmapData = Global.g_ResourcesManager.namespace1::getResForBitmap(this.m_bitName,this.m_type);
      }
      
      public function get resName() : String
      {
         return this.m_bitName;
      }
   }
}

namespace namespace1 = "control.load:IBitmapDataHolder";
