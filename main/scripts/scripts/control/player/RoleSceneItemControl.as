package control.player
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.RenderControl;
   import control.data.DataActionControl;
   import control.map.MapGridControl;
   import data.GameData;
   import data.SceneItemData;
   import data.SceneItemStateData;
   import render.IRenderItem;
   import render.item.SceneItem;
   import ui.prompt.PromptControl;
   import utils.RoleViewList;
   
   public final class RoleSceneItemControl
   {
      
      private static var g_instance:RoleSceneItemControl;
      
      private var m_sceneItemDisplayList:RoleViewList;
      
      public function RoleSceneItemControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         init();
      }
      
      public static function getInstance() : RoleSceneItemControl
      {
         if(g_instance == null)
         {
            g_instance = new RoleSceneItemControl();
         }
         return g_instance;
      }
      
      private function init() : void
      {
         m_sceneItemDisplayList = new RoleViewList();
      }
      
      public function addSceneItem(param1:SceneItemData) : void
      {
         if(!DataActionControl.getInstance().getSceneItemDataCFG(param1))
         {
            PromptControl.getInstance().debugText("应该是propSceneItem或sceneItems配置错误");
            return;
         }
         GameData.g_sceneItemDataList.put(param1.id,param1);
         var _loc2_:IRenderItem = new SceneItem(param1,DataActionControl.getInstance(),Global.g_ResourcesManager,RenderControl.getInstance());
         m_sceneItemDisplayList.addRole(param1.id,_loc2_);
         Global.g_SceneManager.addChildToScene(_loc2_.self,3);
         staticCFG.pushSpriteList(_loc2_.self);
         setItemBlockGrid(param1,param1.isObstacle);
      }
      
      public function getSceneItemByData(param1:SceneItemData) : SceneItem
      {
         if(!DataActionControl.getInstance().getSceneItemDataCFG(param1))
         {
            PromptControl.getInstance().debugText("应该是propSceneItem或sceneItems配置错误");
            return null;
         }
         return new SceneItem(param1,DataActionControl.getInstance(),Global.g_ResourcesManager,RenderControl.getInstance());
      }
      
      public function removeSceneItemData(param1:int) : void
      {
         GameData.g_sceneItemDataList.remove(param1);
      }
      
      public function updateSceneItemState(param1:SceneItemStateData) : void
      {
         var _loc4_:int = 0;
         var _loc3_:SceneItemData = GameData.g_sceneItemDataList.getValue(param1.gid);
         var _loc2_:SceneItem = m_sceneItemDisplayList.getRole(param1.gid) as SceneItem;
         if(_loc2_ && _loc3_)
         {
            if(param1.xoffset != 0)
            {
               _loc4_ = _loc3_.x + param1.xoffset;
               _loc3_.x = _loc4_;
            }
            _loc3_.HP = param1.hp;
            _loc2_.updatePositon();
            if(_loc3_.isObstacle == 1)
            {
            }
         }
      }
      
      public function getSceneItem(param1:int) : SceneItem
      {
         return m_sceneItemDisplayList.getRole(param1) as SceneItem;
      }
      
      public function setItemBlockGrid(param1:SceneItemData, param2:int = 1) : void
      {
         MapGridControl.getInstance().setCellStateByItem(param1.x,param1.y,param1.obstacleW,param1.obstacleH,param2);
      }
      
      public function removeSceneItemDisplay(param1:int) : void
      {
         var _loc3_:SceneItemData = GameData.g_sceneItemDataList.getValue(param1);
         var _loc2_:SceneItem = m_sceneItemDisplayList.removeRole(param1) as SceneItem;
         if(_loc2_)
         {
            if(_loc2_.parent)
            {
               _loc2_.parent.removeChild(_loc2_);
            }
            staticCFG.popSpriteList(_loc2_);
            _loc2_.destroy();
         }
         if(_loc3_)
         {
            setItemBlockGrid(_loc3_,0);
            _loc3_.isDead = true;
         }
      }
      
      public function clear() : void
      {
         var _loc1_:String = null;
         for(_loc1_ in m_sceneItemDisplayList.map.content)
         {
            removeSceneItemDisplay(int(_loc1_));
         }
         m_sceneItemDisplayList.map.clear();
         GameData.g_sceneItemDataList.clear();
      }
   }
}

