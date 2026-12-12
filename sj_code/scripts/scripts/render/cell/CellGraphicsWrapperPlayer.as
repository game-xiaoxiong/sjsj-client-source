package render.cell
{
   import control.load.IBitmapDataHolder;
   import control.load.IProxyMsg;
   import data.ActionData;
   import event.CellWrapperEvent;
   import flash.display.BitmapData;
   import flash.display.Graphics;
   import flash.geom.Matrix;
   
   public class CellGraphicsWrapperPlayer extends CellGraphicsWrapper
   {
      
      public function CellGraphicsWrapperPlayer(param1:IBitmapDataHolder, param2:Graphics, param3:int = 1)
      {
         super(param1,param2,param3);
      }
      
      override public function resetResource(param1:IProxyMsg) : void
      {
         m_isDraw = true;
         dispatchEvent(new CellWrapperEvent(CellWrapperEvent.BITMAPDATA_LOAD_COMPLETE));
      }
      
      override public function get data() : ActionData
      {
         return m_orgActData;
      }
      
      override public function get bitmapData() : BitmapData
      {
         return m_bitmapData;
      }
      
      override public function get matrix() : Matrix
      {
         return m_drawMatrix;
      }
   }
}

