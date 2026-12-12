package render.item
{
   import control.IRenderControl;
   import control.load.IBitmapDataHolder;
   import data.ActionData;
   import data.IActionDataHolder;
   import data.SceneItemData;
   import event.CellWrapperEvent;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import render.IRenderItem;
   import render.cell.CellGraphicsWrapper;
   
   public class SceneItem extends Sprite implements IRenderItem
   {
      
      private static var i:int;
      
      private var m_data:SceneItemData;
      
      private var m_bitmapDataHolder:IBitmapDataHolder;
      
      private var m_actionDataHolder:IActionDataHolder;
      
      private var m_renderManager:IRenderControl;
      
      private var m_body:CellGraphicsWrapper;
      
      private var m_isbad:Boolean;
      
      public function SceneItem(param1:SceneItemData, param2:IActionDataHolder, param3:IBitmapDataHolder, param4:IRenderControl)
      {
         super();
         m_data = param1;
         m_bitmapDataHolder = param3;
         m_actionDataHolder = param2;
         m_renderManager = param4;
         init();
      }
      
      private function init() : void
      {
         mouseChildren = false;
         mouseEnabled = false;
         m_body = new CellGraphicsWrapper(m_bitmapDataHolder,graphics,9);
         m_body.addEventListener("bitmapDataLoadComplete",onCellBitmapDataComplete);
         var _loc1_:ActionData = m_actionDataHolder.getSceneItemActionData(m_data.actId);
         setActionData(_loc1_);
      }
      
      private function onCellBitmapDataComplete(param1:CellWrapperEvent) : void
      {
         this.refresh(0);
      }
      
      private function setActionData(param1:ActionData) : void
      {
         m_data.obstacleH = param1.m_obstacleH;
         m_data.obstacleW = param1.m_obstacleW;
         m_body.reset(param1);
         refresh(0);
      }
      
      public function refresh(param1:int) : void
      {
         graphics.clear();
         m_body.render(param1);
         x = m_data.x;
         y = m_data.y;
      }
      
      public function start() : void
      {
         m_renderManager.addItem(this);
      }
      
      public function stop() : void
      {
         m_renderManager.removeItem(this);
      }
      
      public function destroy() : void
      {
         if(m_body == null)
         {
            return;
         }
         graphics.clear();
         m_body.removeEventListener("bitmapDataLoadComplete",onCellBitmapDataComplete);
         m_body.destroy();
         m_renderManager.removeItem(this);
         m_bitmapDataHolder = null;
         m_renderManager = null;
         m_actionDataHolder = null;
         m_body = null;
      }
      
      public function updatePositon() : void
      {
         var _loc1_:ActionData = null;
         x = m_data.x;
         y = m_data.y;
         if(m_data.maxHP / m_data.HP >= 2 && !m_isbad && m_data.HP > 0)
         {
            m_isbad = true;
            _loc1_ = m_actionDataHolder.getSceneItemActionData(m_data.damageActId);
            setActionData(_loc1_);
         }
      }
      
      public function get self() : DisplayObjectContainer
      {
         return this;
      }
      
      public function set h(param1:Number) : void
      {
      }
      
      public function get h() : Number
      {
         return 0;
      }
      
      public function addEffect(param1:int, param2:int, param3:int, param4:String = "ACT_buff", param5:int = -1) : void
      {
      }
      
      public function removeEffect(param1:int) : void
      {
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
   }
}

