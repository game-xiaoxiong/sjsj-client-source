package ui.base
{
   import cfg.Global;
   import control.load.IProxyMsg;
   import control.load.IResetResource;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class BitmapNumber extends Bitmap implements IResetResource
   {
      
      protected var m_resName:String;
      
      protected var m_width:int;
      
      protected var m_number:int;
      
      protected var m_numberStr:String;
      
      protected var m_length:int;
      
      public function BitmapNumber(param1:String, param2:int)
      {
         super();
         this.m_resName = param1;
         this.m_width = param2;
         this.m_number = -1;
      }
      
      public function set length(param1:int) : void
      {
         this.m_length = param1;
      }
      
      public function get length() : int
      {
         return this.m_length;
      }
      
      public function resetResource(param1:IProxyMsg) : void
      {
         if(Boolean(bitmapData))
         {
            bitmapData.dispose();
         }
         bitmapData = this.getNumberBitmap(this.numberStr,this.m_resName,this.m_width);
      }
      
      public function set number(param1:int) : void
      {
         if(param1 < 0)
         {
            return;
         }
         if(this.m_number == param1)
         {
            return;
         }
         this.m_number = param1;
         if(Boolean(bitmapData))
         {
            bitmapData.dispose();
         }
         bitmapData = this.getNumberBitmap(this.numberStr,this.m_resName,this.m_width);
      }
      
      public function get number() : int
      {
         return this.m_number;
      }
      
      public function get numberStr() : String
      {
         this.m_numberStr = Math.abs(this.m_number).toString();
         while(this.m_numberStr.length < this.m_length)
         {
            this.m_numberStr = "0" + this.m_numberStr;
         }
         return this.m_numberStr;
      }
      
      private function getNumberBitmap(param1:String, param2:String, param3:int = 0) : BitmapData
      {
         var _loc4_:int = 0;
         var _loc5_:String = null;
         var _loc6_:BitmapData = null;
         var _loc7_:BitmapData = null;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         _loc5_ = param1;
         _loc6_ = Global.g_ResourcesManager.getResForBitmap(param2,1,this);
         if(!_loc6_)
         {
            return null;
         }
         _loc9_ = _loc6_.height;
         _loc8_ = _loc6_.width / 10;
         if(param3 == 0)
         {
            param3 = _loc8_;
         }
         _loc10_ = param3;
         _loc7_ = new BitmapData(_loc10_ * _loc5_.length + (_loc8_ - _loc10_),_loc9_,true,1184274);
         var _loc11_:int = 0;
         while(_loc11_ < _loc5_.length)
         {
            _loc7_.copyPixels(_loc6_,new Rectangle(int(_loc5_.charAt(_loc11_)) * _loc8_,0,_loc8_,_loc9_),new Point(_loc11_ * _loc10_,0),null,null,true);
            _loc11_++;
         }
         return _loc7_;
      }
   }
}

