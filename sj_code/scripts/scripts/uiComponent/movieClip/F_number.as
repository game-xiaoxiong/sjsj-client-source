package uiComponent.movieClip
{
   import cfg.Global;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class F_number extends Bitmap
   {
      
      private var m_bitmpaNameArr:Array;
      
      private var m_width:int;
      
      private var m_height:int;
      
      private var m_number:int = -1;
      
      private var m_numberStr:String = "";
      
      private var m_length:int;
      
      public function F_number(param1:Array, param2:int, param3:int, param4:int = 1)
      {
         super();
         this.m_bitmpaNameArr = param1;
         this.m_length = param4;
         this.m_width = param2;
         this.m_height = param3;
      }
      
      public function setNumber(param1:int) : void
      {
         if(param1 < 0)
         {
            return;
         }
         var _loc2_:String = this.getNumberStrByNum(param1);
         this.setString(_loc2_);
      }
      
      public function setString(param1:String) : void
      {
         if(param1 == this.m_numberStr)
         {
            return;
         }
         this.m_numberStr = param1;
         if(Boolean(bitmapData))
         {
            bitmapData.dispose();
         }
         bitmapData = this.getNumberBitmap(this.m_numberStr,this.m_bitmpaNameArr,this.m_width,this.m_height);
      }
      
      private function getNumberStrByNum(param1:int) : String
      {
         var _loc2_:String = Math.abs(param1).toString();
         while(_loc2_.length < this.m_length)
         {
            _loc2_ = "0" + _loc2_;
         }
         return _loc2_;
      }
      
      private function getNumberBitmap(param1:String, param2:Array, param3:int, param4:int) : BitmapData
      {
         var _loc5_:BitmapData = null;
         var _loc6_:int = 0;
         var _loc8_:String = null;
         var _loc9_:BitmapData = null;
         _loc5_ = new BitmapData(param3 * param1.length,param4,true,1184274);
         var _loc7_:int = 0;
         while(_loc7_ < param1.length)
         {
            _loc8_ = param2[param1.charAt(_loc7_)];
            _loc9_ = Global.g_ResourcesManager.namespace1::getResForBitmap(_loc8_,1);
            if(_loc9_)
            {
               _loc5_.copyPixels(_loc9_,new Rectangle(0,0,_loc9_.width,_loc9_.height),new Point(_loc7_ * param3,0),null,null,true);
            }
            _loc7_++;
         }
         return _loc5_;
      }
   }
}

namespace namespace1 = "control.load:IBitmapDataHolder";
