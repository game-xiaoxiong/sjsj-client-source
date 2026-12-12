package render.cell
{
   import control.load.IBitmapDataHolder;
   import event.CellWrapperEvent;
   
   public final class CellGraphicsWrapperGroup
   {
      
      private var cells:Array;
      
      private var m_bitmapDataHolder:IBitmapDataHolder;
      
      public function CellGraphicsWrapperGroup(param1:IBitmapDataHolder)
      {
         super();
         this.m_bitmapDataHolder = param1;
         this.init();
      }
      
      private function init() : void
      {
         this.cells = new Array();
      }
      
      public function getCells() : Array
      {
         return this.cells;
      }
      
      public function addCell(param1:ICell) : void
      {
         this.cells.push(param1);
         param1.addEventListener(CellWrapperEvent.BITMAPDATA_LOAD_COMPLETE,this.onCellBitmapDataComplete);
      }
      
      public function isDraw() : Boolean
      {
         var _loc1_:CellGraphicsWrapperPlayer = null;
         for each(_loc1_ in this.cells)
         {
            if(_loc1_.isDraw)
            {
               return true;
            }
         }
         return false;
      }
      
      public function reset() : void
      {
         var _loc1_:ICell = null;
         if(!this.isAllCellLoadComplete())
         {
            for each(_loc1_ in this.cells)
            {
               _loc1_.setProxyActionData();
            }
         }
      }
      
      private function onCellBitmapDataComplete(param1:CellWrapperEvent) : void
      {
         var _loc2_:ICell = null;
         if(this.isAllCellLoadComplete())
         {
            for each(_loc2_ in this.cells)
            {
               _loc2_.resetBitmapData();
            }
         }
      }
      
      private function isAllCellLoadComplete() : Boolean
      {
         var _loc1_:ICell = null;
         for each(_loc1_ in this.cells)
         {
            if(_loc1_.data != null)
            {
               if(this.m_bitmapDataHolder.hasRes(_loc1_.data.m_cName) == false)
               {
                  return false;
               }
            }
         }
         return true;
      }
      
      public function destroy() : void
      {
         var _loc1_:ICell = null;
         for each(_loc1_ in this.cells)
         {
            _loc1_.removeEventListener(CellWrapperEvent.BITMAPDATA_LOAD_COMPLETE,this.onCellBitmapDataComplete);
         }
         this.cells.length = 0;
         this.cells = null;
         this.m_bitmapDataHolder = null;
      }
   }
}

