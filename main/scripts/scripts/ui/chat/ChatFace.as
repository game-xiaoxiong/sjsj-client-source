package ui.chat
{
   import control.load.IBitmapDataHolder;
   import data.ActionData;
   import data.IActionDataHolder;
   import flash.display.Sprite;
   import render.cell.CellGraphicsWrapper;
   
   public final class ChatFace extends Sprite
   {
      
      private var m_main:CellGraphicsWrapper;
      
      private var m_bitmapHolder:IBitmapDataHolder;
      
      private var m_actionDataHolder:IActionDataHolder;
      
      private var m_actID:int;
      
      public function ChatFace(param1:IBitmapDataHolder, param2:IActionDataHolder, param3:int)
      {
         super();
         m_bitmapHolder = param1;
         m_actionDataHolder = param2;
         m_actID = param3;
         init();
      }
      
      private function init() : void
      {
         m_main = new CellGraphicsWrapper(m_bitmapHolder,graphics,1);
         var _loc1_:ActionData = m_actionDataHolder.getActionData("emotion",-1,m_actID);
         if(_loc1_)
         {
            m_main.reset(_loc1_);
            m_main.render(0);
         }
      }
      
      public function refresh(param1:int) : void
      {
         graphics.clear();
         m_main.render(param1);
      }
      
      public function destroy() : void
      {
         m_main.destroy();
         m_main = null;
         m_bitmapHolder = null;
         m_actionDataHolder = null;
      }
   }
}

