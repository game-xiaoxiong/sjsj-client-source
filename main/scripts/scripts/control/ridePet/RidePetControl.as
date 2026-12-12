package control.ridePet
{
   import animation.ITween;
   import cfg.Global;
   import cfg.staticCFG;
   import control.ObjectManager;
   import control.TweenControl;
   import data.GameData;
   import data.IroleData;
   import data.PetData;
   import data.PlayerData;
   import data.RoleData;
   import data.pet.PetEvent;
   import event.GameEvent;
   import flash.events.EventDispatcher;
   import func.waterGuide.data.WaterGuideConfigData;
   import render.role.RidePet;
   import utils.HashMap;
   
   public class RidePetControl extends EventDispatcher implements ITween
   {
      
      public static const XIAOXIAOGUI:int = 1;
      
      public static const FUYUN:int = 2;
      
      public static const FEIYU:int = 3;
      
      private static var m_instance:RidePetControl;
      
      private var m_petList:HashMap;
      
      private var m_defaultWaterProof:int = -1;
      
      public function RidePetControl()
      {
         super();
         if(m_instance)
         {
            throw Error("单例");
         }
         init();
      }
      
      public static function getInstance() : RidePetControl
      {
         if(!m_instance)
         {
            m_instance = new RidePetControl();
         }
         return m_instance;
      }
      
      private function init() : void
      {
         m_petList = new HashMap();
         TweenControl.getInstance().addTween(this);
         Global.g_NetEvents.addEventListener("GAME_SCENETYPE_SUCCESS_CHANGE",onSwitchMap);
         Global.g_LocalEvents.addEventListener("PetChange",onPetChange);
         Global.g_LocalEvents.addEventListener("PetStateChange",onPetChange);
      }
      
      public function setDefaultWaterProof(param1:int) : void
      {
         m_defaultWaterProof = param1;
         for each(var _loc2_:RidePet in m_petList.content)
         {
            _loc2_.data.soulID = m_defaultWaterProof;
         }
      }
      
      public function getWaterProof(param1:IroleData) : int
      {
         if(param1 && m_defaultWaterProof == -1)
         {
            return WaterGuideConfigData.getInstance().getSoulIdByPropId(param1.waterProof);
         }
         return m_defaultWaterProof;
      }
      
      protected function onSwitchMap(param1:GameEvent) : void
      {
         var _loc2_:* = null;
         if(!checkSelfCanShowWaterSoul())
         {
            removeRidePetFromRole(GameData.me);
         }
         else
         {
            checkAndAddRidePet(GameData.me);
         }
      }
      
      public function checkAndAddRidePet(param1:RoleData) : void
      {
         var _loc3_:Array = [21213,21217,21221];
         var _loc2_:int = int(staticCFG.g_mapID);
         if(param1 is PlayerData && (param1 as PlayerData).siteType == 0)
         {
            if(_loc3_.indexOf(_loc2_) != -1 && param1.waterProof == 0)
            {
               addRidePetToRole(param1,1011);
            }
            else
            {
               addRidePetToRole(param1);
            }
         }
         else if(!(param1 is PlayerData && (param1 as PlayerData).siteType == 1))
         {
            addRidePetToRole(param1);
         }
      }
      
      private function addRidePetToRole(param1:RoleData, param2:int = -1) : void
      {
         if(!checkSelfCanShowWaterSoul())
         {
            return;
         }
         if(m_petList.getValue(param1.id))
         {
            return;
         }
         var _loc4_:RidePet = getOrCreateRidePet(param1.id);
         var _loc3_:PetData = new PetData();
         if(param2 == -1)
         {
            _loc3_.soulID = getWaterProof(param1);
         }
         else
         {
            _loc3_.soulID = param2;
         }
         _loc3_.resetPetData(param1);
         _loc3_.titleName = "";
         _loc4_.reset(_loc3_);
         m_petList.put(param1.id,_loc4_);
         showOrHideWaterSoul(true,param1.id);
      }
      
      public function removeRidePetFromRole(param1:IroleData) : void
      {
         if(param1 == null)
         {
            return;
         }
         showOrHideWaterSoul(false,param1.id);
         if(m_petList.getValue(param1.id))
         {
            m_petList.remove(param1.id);
         }
      }
      
      private function showOrHideWaterSoul(param1:Boolean, param2:int) : void
      {
         var _loc3_:RidePet = null;
         if(m_petList.getValue(param2))
         {
            _loc3_ = m_petList.getValue(param2) as RidePet;
            _loc3_.showOrHide(param1);
         }
      }
      
      private function checkSelfCanShowWaterSoul() : Boolean
      {
         return staticCFG.checkInWater();
      }
      
      private function getOrCreateRidePet(param1:int) : RidePet
      {
         if(m_petList.getValue(param1))
         {
            return m_petList.getValue(param1);
         }
         return ObjectManager.getInstance().getRidePet();
      }
      
      public function getExistedRidePet(param1:int) : RidePet
      {
         return m_petList.getValue(param1);
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
      }
      
      public function destroy() : void
      {
      }
      
      public function onPetChange(param1:PetEvent) : void
      {
      }
   }
}

