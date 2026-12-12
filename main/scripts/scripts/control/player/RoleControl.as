package control.player
{
   import cfg.staticCFG;
   import control.buff.BuffControl;
   import control.map.MapControl;
   import control.map.MapInteractiveControl;
   import control.skill.HitTestCampManage;
   import control.ui.DialgoBubbleControl;
   import data.GameData;
   import data.RoleData;
   import ui.profile.RoleInfoManager;
   import utils.PropertyUtils;
   
   public final class RoleControl
   {
      
      private static var _instance:RoleControl;
      
      public function RoleControl()
      {
         super();
         if(_instance)
         {
            throw Error("单列");
         }
      }
      
      public static function getInstance() : RoleControl
      {
         if(_instance == null)
         {
            _instance = new RoleControl();
         }
         return _instance;
      }
      
      public function updateMeUI(param1:int) : void
      {
         if(param1 == GameData.g_id && GameData.me)
         {
            RoleInfoManager.updateRole(GameData.me);
         }
      }
      
      public function clear() : void
      {
         HitTestCampManage.clear();
         DialgoBubbleControl.getInstance().clear();
         RoleBulletControl.getInstance().clear();
         RolePlayerControl.getInstance().clear();
         RoleMonsterControl.getInstance().clear();
         RoleSceneItemControl.getInstance().clear();
         RoleDropItemControl.getInstance().clear();
         RoleSceneEffectControl.getInstance().clear();
      }
      
      private function changeAllRoleShadow() : void
      {
         if(staticCFG.isHideScene())
         {
            return;
         }
         RolePlayerControl.getInstance().resetAllRoleShadow(MapControl.getInstance().mapData.shadowType);
         RoleMonsterControl.getInstance().resetAllRoleShadow(MapControl.getInstance().mapData.shadowType);
      }
      
      public function resetAfterMapSwitch() : void
      {
         this.changeAllRoleShadow();
      }
      
      public function resetMeBuff() : void
      {
         if(GameData.me)
         {
            if(GameData.me.buffContainer)
            {
               GameData.me.buffContainer.clear();
            }
            MapInteractiveControl.getInstance().lastGameArea = staticCFG.GameArea;
            BuffControl.getInstance().updateOtherPlayerFace(GameData.g_id);
         }
      }
      
      public function updateOtherPlayerFace(param1:int, param2:int) : void
      {
         var _loc4_:RoleData = null;
         var _loc3_:Boolean = false;
         if(param1 > 0)
         {
            _loc4_ = GameData.g_playerList.getPlayer(param1);
         }
         else
         {
            _loc4_ = GameData.g_monsterList.getMonster(param1);
         }
         if(param2 == GameData.g_id || param1 == GameData.g_id)
         {
            _loc3_ = true;
         }
         if(_loc4_)
         {
            RoleInfoManager.updateRole(_loc4_,_loc3_);
         }
      }
      
      public function updateRoleProperty(param1:int, param2:int, param3:int) : void
      {
         var _loc4_:RoleData = null;
         if(param1 > 0)
         {
            _loc4_ = GameData.g_playerList.getPlayer(param1);
         }
         else
         {
            _loc4_ = GameData.g_monsterList.getMonster(param1);
         }
         if(_loc4_)
         {
            PropertyUtils.setProperty(_loc4_,param2,param3);
            RoleInfoManager.updateRole(_loc4_,param1 != GameData.g_id);
         }
      }
   }
}

