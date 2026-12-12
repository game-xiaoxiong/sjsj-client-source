package render.map
{
   import cfg.Global;
   import data.ActionData;
   import data.GameData;
   import data.map.DecorationData;
   import event.CellWrapperEvent;
   import flash.display.DisplayObjectContainer;
   import flash.display.Shape;
   import flash.geom.Rectangle;
   import func.tiangou.TiangouModule;
   import render.IRenderItem;
   import render.cell.CellGraphicsWrapper;
   
   public final class ItemDecoration extends Shape implements IRenderItem
   {
      
      private var m_body:CellGraphicsWrapper;
      
      private var m_data:DecorationData;
      
      private var m_rendered:Boolean;
      
      private var m_actionData:ActionData;
      
      private var m_isDay:Boolean = true;
      
      public function ItemDecoration(param1:DecorationData)
      {
         super();
         m_data = param1;
         init();
      }
      
      private function init() : void
      {
         x = m_data.x;
         y = m_data.y;
         if(m_data.id == 630037)
         {
            y = m_data.y + 45;
            m_data.actionData.m_y = -38;
         }
         m_body = new CellGraphicsWrapper(Global.g_ResourcesManager,graphics,9);
         m_body.addEventListener("bitmapDataLoadComplete",onBitmapComplete);
         if(GameData.me.mapID == 10101)
         {
            this.changeRes(TiangouModule.skyChange.checkIsDay());
         }
         else
         {
            m_body.reset(m_data.actionData);
         }
      }
      
      public function changeRes(param1:Boolean) : void
      {
         if(param1)
         {
            m_body.reset(m_data.actionData);
         }
         else
         {
            this.m_actionData = this.m_data.actionData.clone();
            this.m_actionData.m_cName = this.m_data.actionData.m_cName + "ye";
            m_body.reset(this.m_actionData);
         }
      }
      
      private function onBitmapComplete(param1:CellWrapperEvent) : void
      {
         render(0);
      }
      
      public function refresh(param1:int) : void
      {
         if(m_rendered && m_data.actionData.m_fNum <= 1)
         {
            return;
         }
         if(m_data.actionData.m_fNum <= 1)
         {
            m_rendered = true;
         }
         render(param1);
      }
      
      private function render(param1:int) : void
      {
         graphics.clear();
         m_body.render(param1);
      }
      
      public function debug() : void
      {
         var _loc3_:int = this.width;
         var _loc1_:int = this.height;
         var _loc2_:Rectangle = this.getBounds(this);
         this.graphics.clear();
         this.graphics.beginFill(65280,0.5);
         this.graphics.drawRect(_loc2_.x,_loc2_.y,_loc3_,_loc1_);
         this.graphics.endFill();
      }
      
      public function destroy() : void
      {
         this.graphics.clear();
         this.m_body.destroy();
         this.m_body = null;
         this.m_data = null;
      }
      
      public function get self() : DisplayObjectContainer
      {
         return null;
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function removeEffect(param1:int) : void
      {
      }
      
      public function addEffect(param1:int, param2:int, param3:int, param4:String = "ACT_buff", param5:int = -1) : void
      {
      }
      
      public function get h() : Number
      {
         return 0;
      }
      
      public function set h(param1:Number) : void
      {
      }
      
      public function checkData(param1:int) : Boolean
      {
         if(this.m_data)
         {
            return this.m_data.id == param1;
         }
         return false;
      }
   }
}

