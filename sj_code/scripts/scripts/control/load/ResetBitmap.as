package control.load
{
   import cfg.Global;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.events.Event;
   import flash.geom.Point;
   import ui.base.UIFactory;
   
   public class ResetBitmap extends Bitmap implements IResetResource
   {
      
      private var m_bitName:String;
      
      private var m_iconWidth:Number = 0;
      
      private var m_iconHeight:Number = 0;
      
      public function ResetBitmap(param1:String = "", param2:int = 1)
      {
         super();
         if(param1 == "")
         {
            return;
         }
         this.getBitmapDataByStr(param1,param2);
      }
      
      public function get iconWidth() : Number
      {
         return this.m_iconWidth;
      }
      
      public function getBitmapData(param1:BitmapData, param2:int = 1, param3:int = 0, param4:int = 0) : void
      {
         this.bitmapData = param1;
         if(Boolean(this.bitmapData))
         {
            if(param3 > 0 && param4 > 0)
            {
               this.bitmapData = UIFactory.cutoutBitmapData(this.bitmapData,new Point(0,0),new Point(param3,param4));
            }
            else
            {
               this.m_iconWidth = bitmapData.width;
            }
            dispatchEvent(new Event("IconComplete"));
         }
         else
         {
            this.m_iconWidth = param3;
            this.m_iconHeight = param4;
         }
      }
      
      public function getBitmapDataByStr(param1:String, param2:int = 1, param3:int = 0, param4:int = 0) : void
      {
         this.m_bitName = param1;
         this.bitmapData = Global.g_ResourcesManager.getResForBitmap(this.m_bitName,param2,this);
         if(Boolean(this.bitmapData))
         {
            if(param3 > 0 && param4 > 0)
            {
               this.bitmapData = UIFactory.cutoutBitmapData(this.bitmapData,new Point(0,0),new Point(param3,param4));
            }
            else
            {
               this.m_iconWidth = bitmapData.width;
            }
            dispatchEvent(new Event("IconComplete"));
         }
         else
         {
            this.m_iconWidth = param3;
            this.m_iconHeight = param4;
         }
      }
      
      public function setScale(param1:int = 0, param2:int = 0) : void
      {
         if(Boolean(this.bitmapData))
         {
            if(param1 > 0 && param2 > 0)
            {
               this.bitmapData = UIFactory.scale(this.bitmapData,param1,param2);
            }
         }
      }
      
      public function resetResource(param1:IProxyMsg) : void
      {
         this.getBitmapDataByStr(this.m_bitName,1,this.m_iconWidth,this.m_iconHeight);
      }
      
      public function get resName() : String
      {
         return this.m_bitName;
      }
   }
}

