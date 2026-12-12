package control.map.scroll
{
   import control.map.MapControl;
   import data.GameData;
   import data.map.MapLayerData;
   import flash.display.Graphics;
   
   public final class ScrollMapAutoHorizontal extends AbsScrollMap
   {
      
      private var m_leftOrRight:int;
      
      private var m_lastX:int;
      
      public function ScrollMapAutoHorizontal(param1:MapLayerData, param2:int)
      {
         super(param1);
         m_leftOrRight = param2;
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
            m_drawMatrix.tx += (int(m_layerData.autoScrollSpeed * param6 + (m_lastX - param2) * m_leftOrRight)) * m_leftOrRight;
            m_drawMatrix.tx %= m_bitmapData.width;
            m_drawMatrix.ty = -param3;
            draw(param1,param2,param3,param4,param5);
            m_lastX = param2;
         }
      }
   }
}

