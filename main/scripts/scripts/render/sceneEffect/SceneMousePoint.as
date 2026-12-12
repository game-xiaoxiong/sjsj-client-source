package render.sceneEffect
{
   import cfg.Global;
   import control.RenderControl;
   import control.data.DataActionControl;
   import data.ActionData;
   import flash.display.DisplayObjectContainer;
   import flash.display.Shape;
   import render.IRenderItem;
   import render.cell.CellGraphicsWrapper;
   import render.cell.ICell;
   
   public class SceneMousePoint extends Shape implements IRenderItem
   {
      
      private static var g_instance:SceneMousePoint;
      
      private var m_body:ICell;
      
      private var m_actData:ActionData;
      
      private var m_mouseX:int;
      
      private var m_mouseY:int;
      
      public function SceneMousePoint()
      {
         super();
         if(g_instance)
         {
            throw Error("单列!");
         }
         init();
      }
      
      public static function getInstance() : SceneMousePoint
      {
         if(g_instance == null)
         {
            g_instance = new SceneMousePoint();
         }
         return g_instance;
      }
      
      private function init() : void
      {
         m_body = new CellGraphicsWrapper(Global.g_ResourcesManager,graphics);
         m_actData = DataActionControl.getInstance().getActionData("ACT_movie",-1,11);
      }
      
      public function setActionData(param1:int, param2:int) : void
      {
         Global.g_SceneManager.addChildToScene(this,3);
         RenderControl.getInstance().addItem(this);
         m_mouseX = param1;
         m_mouseY = param2;
         m_body.reset(m_actData);
      }
      
      public function refresh(param1:int) : void
      {
         x = m_mouseX;
         y = m_mouseY;
         graphics.clear();
         m_body.render(param1);
      }
      
      public function destroy() : void
      {
         Global.g_SceneManager.removeChildFromScene(this,3);
         RenderControl.getInstance().removeItem(this);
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
   }
}

