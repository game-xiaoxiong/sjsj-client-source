package control.player
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.RenderControl;
   import control.data.DataActionControl;
   import control.events.DataRoleEvent;
   import data.GameData;
   import data.SceneDropItemData;
   import flash.events.MouseEvent;
   import flash.utils.Dictionary;
   import render.IRenderItem;
   import render.item.SceneDropItem;
   import utils.RoleViewList;
   
   public final class RoleDropItemControl
   {
      
      private static var g_instance:RoleDropItemControl;
      
      private var m_sceneDropItemDisplayList:RoleViewList;
      
      private var cacheCurCollect:SceneDropItem;
      
      private var m_dict:Dictionary;
      
      public function RoleDropItemControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         this.init();
      }
      
      public static function getInstance() : RoleDropItemControl
      {
         if(g_instance == null)
         {
            g_instance = new RoleDropItemControl();
         }
         return g_instance;
      }
      
      private function init() : void
      {
         this.m_sceneDropItemDisplayList = new RoleViewList();
         this.m_dict = new Dictionary();
      }
      
      public function addDropItem(param1:SceneDropItemData) : void
      {
         var _loc2_:IRenderItem = null;
         if(!GameData.g_sceneDropItemDataList.getValue(param1.id))
         {
            GameData.g_sceneDropItemDataList.put(param1.id,param1);
            _loc2_ = new SceneDropItem(param1,DataActionControl.getInstance(),Global.g_ResourcesManager,RenderControl.getInstance());
            staticCFG.pushSpriteList(_loc2_.self);
            Global.g_SceneManager.addChildToScene(_loc2_.self,3);
            this.m_sceneDropItemDisplayList.addRole(param1.id,_loc2_);
            RenderControl.getInstance().addItem(_loc2_);
         }
      }
      
      public function onCollectComplete() : void
      {
         this.cacheCurCollect = null;
      }
      
      private function onSceneItemClick(param1:MouseEvent) : void
      {
         if(cacheCurCollect != null)
         {
            cacheCurCollect.cancelCollect();
         }
         var _loc2_:SceneDropItem = param1.target as SceneDropItem;
         if(_loc2_.state() == 0)
         {
            MoveAllPlayerControl.getInstance().pickupOneItem(_loc2_.data);
         }
         else if(_loc2_.state() == 1)
         {
            trace("click");
            _loc2_.touchItem();
            cacheCurCollect = _loc2_;
            GameData.me.addEventListener(DataRoleEvent.CHANGE_ACTION,interruptCollect);
         }
         else
         {
            trace("无效的一个场景物件。");
         }
      }
      
      private function interruptCollect(param1:DataRoleEvent) : void
      {
         if(cacheCurCollect == null)
         {
            trace("interruptCollect error: cacheCurCollect is null.");
            return;
         }
         cacheCurCollect.cancelCollect();
         cacheCurCollect = null;
         GameData.me.removeEventListener(DataRoleEvent.CHANGE_ACTION,interruptCollect);
      }
      
      public function removeDropItem(param1:int) : SceneDropItemData
      {
         var _loc2_:SceneDropItemData = GameData.g_sceneDropItemDataList.remove(param1);
         var _loc3_:SceneDropItem = this.m_sceneDropItemDisplayList.removeRole(param1) as SceneDropItem;
         if(_loc3_)
         {
            if(_loc3_.parent)
            {
               _loc3_.parent.removeChild(_loc3_);
            }
            Global.g_SceneManager.removeChildFromScene(_loc3_.self,3);
            staticCFG.popSpriteList(_loc3_);
            _loc3_.destroy();
            RenderControl.getInstance().removeItem(_loc3_);
         }
         return _loc2_;
      }
      
      public function checkExitDropItem() : Boolean
      {
         var _loc1_:SceneDropItemData = null;
         for each(_loc1_ in GameData.g_sceneDropItemDataList.content)
         {
            if(_loc1_ && !_loc1_.picked && _loc1_.pickUpSoulId != 10179)
            {
               return true;
            }
         }
         return false;
      }
      
      public function clear() : void
      {
         var _loc1_:String = null;
         for(_loc1_ in this.m_sceneDropItemDisplayList.map.content)
         {
            this.removeDropItem(int(_loc1_));
         }
         this.m_sceneDropItemDisplayList.map.clear();
      }
   }
}

