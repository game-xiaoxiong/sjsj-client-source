package control.load.msg
{
   import Loading.LoadingConf;
   import data.ActionData;
   import flash.display.BitmapData;
   import flash.display.BitmapDataChannel;
   import flash.geom.Point;
   
   public class ProxyMsgBitmapData extends AbsProxyMsg
   {
      
      public function ProxyMsgBitmapData()
      {
         super();
         m_resourceType = AbsProxyMsg.RESOURCE_TYPE_BITMAP;
         isTimeoutReload = true;
         m_timeoutTime = 60000;
      }
      
      override public function complete(param1:Object) : Boolean
      {
         var object:Object = param1;
         var t_bitmapDataClass:* = null;
         var t_bitmapDataAlphaClass:* = null;
         var t_className:* = null;
         var t_classAlphaName:* = null;
         var t_actionData:* = null;
         var _data:* = object;
         if(m_param is ActionData)
         {
            t_actionData = m_param;
            t_className = t_actionData.m_cName;
            m_filterColor = t_actionData.m_filterColor;
         }
         else
         {
            t_className = m_param;
         }
         try
         {
            t_bitmapDataClass = _data.applicationDomain.getDefinition(t_className) as Class;
         }
         catch(e:Error)
         {
            return false;
         }
         if(m_filterColor == 10)
         {
            t_classAlphaName = t_className + "_alpha";
            t_bitmapDataAlphaClass = _data.applicationDomain.getDefinition(t_classAlphaName) as Class;
         }
         LoadingConf.g_resManager.putRes(t_className,t_bitmapDataClass);
         if(Boolean(t_bitmapDataAlphaClass))
         {
            LoadingConf.g_resManager.putRes(t_classAlphaName,t_bitmapDataAlphaClass);
            this.copyAlphaFromOtherImage(t_bitmapDataClass,t_bitmapDataAlphaClass,t_className);
         }
         else
         {
            this.copyColor(t_bitmapDataClass,t_className);
         }
         return super.complete(_data);
      }
      
      private function copyAlphaFromOtherImage(param1:Class, param2:Class, param3:String) : void
      {
         var _loc4_:BitmapData = new param1(1,1) as BitmapData;
         var _loc5_:BitmapData = new BitmapData(_loc4_.width,_loc4_.height,true);
         var _loc6_:BitmapData = new param2(1,1) as BitmapData;
         _loc5_.copyPixels(_loc4_,_loc4_.rect,new Point(0,0));
         _loc5_.copyChannel(_loc6_,_loc6_.rect,new Point(0,0),BitmapDataChannel.RED,BitmapDataChannel.ALPHA);
         LoadingConf.g_resManager.putResBitmapData(param3,_loc5_);
         _loc4_.dispose();
         _loc6_.dispose();
      }
      
      private function copyColor(param1:Class, param2:String) : void
      {
         var _loc3_:BitmapData = null;
         var _loc4_:BitmapData = null;
         if(m_filterColor != 0)
         {
            _loc3_ = new param1(1,1) as BitmapData;
            _loc4_ = new BitmapData(_loc3_.width,_loc3_.height,true);
            _loc4_.copyPixels(_loc3_,_loc3_.rect,new Point(0,0));
            _loc4_.copyChannel(_loc4_,_loc4_.rect,new Point(0,0),m_filterColor,BitmapDataChannel.ALPHA);
            LoadingConf.g_resManager.putResBitmapData(param2,_loc4_);
            _loc3_.dispose();
         }
      }
   }
}

