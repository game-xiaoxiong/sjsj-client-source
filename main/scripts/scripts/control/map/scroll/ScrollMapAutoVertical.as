package control.map.scroll
{
   import control.map.MapControl;
   import data.GameData;
   import data.map.MapLayerData;
   import flash.display.Graphics;
   
   public final class ScrollMapAutoVertical extends AbsScrollMap
   {
      
      private var m_lastY:int;
      
      private var m_upOrDown:int;
      
      public function ScrollMapAutoVertical(param1:MapLayerData, param2:int)
      {
         super(param1);
         m_upOrDown = param2;
      }
      
      override public function scroll(param1:Graphics, param2:int, param3:int, param4:int, param5:int, param6:int, param7:Boolean) : void
      {
         if(MapControl.getInstance().mapData.isParkourInstance && GameData.me.pauseTime > 0)
         {
            return;
         }
         if(m_bitmapData)
         {
            m_refreshByHand = false;
            m_drawMatrix.tx = int(param2 * m_layerData.speed * -1);
            m_drawMatrix.ty += (int(m_layerData.autoScrollSpeed * param6 + (this.m_lastY - param3) * this.m_upOrDown)) * this.m_upOrDown;
            m_drawMatrix.ty %= m_bitmapData.height;
            draw(param1,param2,param3,param4,param5);
            m_lastY = param3;
         }
      }
   }
}

