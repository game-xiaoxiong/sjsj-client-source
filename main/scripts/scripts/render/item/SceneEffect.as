package render.item
{
   import control.load.IBitmapDataHolder;
   import data.ActionData;
   import data.IActionDataHolder;
   import flash.display.DisplayObjectContainer;
   import flash.display.Shape;
   import flash.events.Event;
   import render.IRenderItem;
   import render.cell.CellGraphicsWrapper;
   
   public class SceneEffect extends Shape implements IRenderItem
   {
      
      private var m_body:CellGraphicsWrapper;
      
      private var m_bitmapHolder:IBitmapDataHolder;
      
      private var m_actionDataHolder:IActionDataHolder;
      
      private var m_actID:int;
      
      public function SceneEffect(param1:IBitmapDataHolder, param2:IActionDataHolder, param3:int)
      {
         super();
         m_actID = param3;
         m_bitmapHolder = param1;
         m_actionDataHolder = param2;
         init();
      }
      
      private function init() : void
      {
         m_body = new CellGraphicsWrapper(m_bitmapHolder,graphics,12);
         var _loc1_:ActionData = m_actionDataHolder.getActionData("ACT_movie",-1,m_actID);
         if(_loc1_)
         {
            m_body.reset(_loc1_,true);
            m_body.addEventListener("complete",onActionComplete);
         }
      }
      
      private function onActionComplete(param1:Event) : void
      {
         dispatchEvent(new Event("complete"));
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
      
      public function get self() : DisplayObjectContainer
      {
         return null;
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         this.graphics.clear();
         this.m_body.render(param1);
      }
      
      public function destroy() : void
      {
         this.m_body.removeEventListener("complete",this.onActionComplete);
         this.m_body = null;
         this.m_bitmapHolder = null;
         this.m_actionDataHolder = null;
      }
   }
}

