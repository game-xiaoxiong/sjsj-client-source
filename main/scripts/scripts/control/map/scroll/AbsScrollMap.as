package control.map.scroll
{
   import Loading.LoadingConf;
   import control.load.IProxyMsg;
   import control.map.IScrollMap;
   import data.map.MapLayerData;
   import flash.display.BitmapData;
   import flash.display.Graphics;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.geom.Matrix;
   
   public class AbsScrollMap extends EventDispatcher implements IScrollMap
   {
      
      protected var m_drawMatrix:Matrix;
      
      protected var m_layerData:MapLayerData;
      
      protected var m_bitmapData:BitmapData;
      
      protected var m_refreshByHand:Boolean = false;
      
      public function AbsScrollMap(param1:MapLayerData)
      {
         super();
         m_drawMatrix = new Matrix();
         m_layerData = param1;
      }
      
      public function set bitmapData(param1:BitmapData) : void
      {
         this.m_bitmapData = param1;
      }
      
      public function resetResource(param1:IProxyMsg) : void
      {
         m_bitmapData = LoadingConf.g_resManager.getResForBitmap(param1.param);
         m_refreshByHand = true;
         dispatchEvent(new Event("change"));
      }
      
      public function scroll(param1:Graphics, param2:int, param3:int, param4:int, param5:int, param6:int, param7:Boolean) : void
      {
      }
      
      protected function draw(param1:Graphics, param2:int, param3:int, param4:int, param5:int) : void
      {
         if(m_bitmapData == null)
         {
            return;
         }
         var _loc7_:int = this.m_bitmapData.height;
         var _loc6_:int = this.m_layerData.offsetY;
         m_drawMatrix.ty += _loc6_;
         if(_loc6_ < param3)
         {
            if(_loc6_ + _loc7_ <= param3)
            {
               return;
            }
            if(_loc7_ > param5)
            {
               _loc7_ = param5;
            }
            else
            {
               _loc7_ -= param3 - _loc6_;
            }
            _loc6_ = 0;
         }
         else if(_loc6_ < param3 + param5)
         {
            if(_loc6_ + _loc7_ > param3 + param5)
            {
               _loc7_ = param3 + param5 - _loc6_;
            }
            _loc6_ -= param3;
         }
         else if(_loc6_ >= param3)
         {
            return;
         }
         param1.clear();
         param1.beginBitmapFill(m_bitmapData,m_drawMatrix);
         param1.drawRect(0,_loc6_,param4,_loc7_);
         param1.endFill();
      }
      
      public function destroy() : void
      {
         LoadingConf.g_resManager.removeRes(m_layerData.img);
         m_bitmapData = null;
         m_layerData = null;
         m_drawMatrix = null;
      }
   }
}

