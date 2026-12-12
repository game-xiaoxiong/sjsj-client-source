package control.player
{
   import cfg.Global;
   import control.RenderControl;
   import control.data.DataActionControl;
   import flash.display.DisplayObject;
   import flash.events.Event;
   import render.IRenderItem;
   import render.item.SceneEffect;
   import utils.DisplayTool;
   import utils.HashMap;
   
   public final class RoleSceneEffectControl
   {
      
      private static var g_instance:RoleSceneEffectControl;
      
      private var m_sceneEffectDisplayList:HashMap;
      
      public function RoleSceneEffectControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         this.init();
      }
      
      public static function getInstance() : RoleSceneEffectControl
      {
         if(g_instance == null)
         {
            g_instance = new RoleSceneEffectControl();
         }
         return g_instance;
      }
      
      private function init() : void
      {
         this.m_sceneEffectDisplayList = new HashMap();
      }
      
      public function addEffectItem(param1:int, param2:int, param3:int, param4:int = 1, param5:int = 3) : void
      {
         var _loc6_:IRenderItem = new SceneEffect(Global.g_ResourcesManager,DataActionControl.getInstance(),param1);
         _loc6_.addEventListener("complete",onEffectPlayComplete);
         m_sceneEffectDisplayList.put(_loc6_,_loc6_);
         RenderControl.getInstance().addItem(_loc6_);
         _loc6_.x = param2;
         _loc6_.y = param3;
         (_loc6_ as DisplayObject).scaleX = param4;
         Global.g_SceneManager.addChildToScene(_loc6_ as DisplayObject,param5);
      }
      
      public function removeEffectItem(param1:IRenderItem) : void
      {
         param1.removeEventListener("complete",this.onEffectPlayComplete);
         param1.destroy();
         this.m_sceneEffectDisplayList.remove(param1);
         RenderControl.getInstance().removeItem(param1);
         DisplayTool.removeFromStage(param1 as DisplayObject);
      }
      
      private function onEffectPlayComplete(param1:Event) : void
      {
         var _loc2_:IRenderItem = param1.target as IRenderItem;
         this.removeEffectItem(_loc2_);
      }
      
      public function clear() : void
      {
         var _loc1_:IRenderItem = null;
         for each(_loc1_ in this.m_sceneEffectDisplayList.content)
         {
            this.removeEffectItem(_loc1_);
         }
      }
   }
}

