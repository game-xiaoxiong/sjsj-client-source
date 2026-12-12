package control.map.scroll
{
   import data.map.MapLayerData;
   import flash.display.Graphics;
   
   public final class ScrollMapNormal extends AbsScrollMap
   {
      
      public function ScrollMapNormal(param1:MapLayerData)
      {
         super(param1);
      }
      
      override public function scroll(param1:Graphics, param2:int, param3:int, param4:int, param5:int, param6:int, param7:Boolean) : void
      {
         if(param7 || m_refreshByHand)
         {
            m_refreshByHand = false;
            m_drawMatrix.tx = int(param2 * m_layerData.speed * -1);
            m_drawMatrix.ty = -param3;
            draw(param1,param2,param3,param4,param5);
         }
      }
   }
}

