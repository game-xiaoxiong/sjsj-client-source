package control
{
   import animation.ITween;
   import animation.motion.MotionObjectPool;
   import cfg.Global;
   import cfg.staticCFG;
   import data.GameData;
   import data.IroleData;
   import data.PetData;
   import data.PlayerData;
   import data.RoleData;
   import data.pet.PetEvent;
   import event.GameEvent;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import render.role.TopPet;
   import utils.HashMap;
   
   public class TopPetControl extends EventDispatcher implements ITween
   {
      
      private static var m_instance:TopPetControl;
      
      private var m_petList:HashMap;
      
      private var m_defaultWaterProof:int = 0;
      
      public function TopPetControl()
      {
         super();
         if(m_instance)
         {
            throw Error("单例");
         }
         init();
      }
      
      public static function getInstance() : TopPetControl
      {
         if(!m_instance)
         {
            m_instance = new TopPetControl();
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
         for each(var _loc2_:PlayerData in GameData.g_playerList.map.content)
         {
            _loc2_.dispatchEvent(new Event("TopPetChange"));
         }
      }
      
      public function getWeaponSoul(param1:IroleData) : int
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         if(param1 && m_defaultWaterProof == 0)
         {
            _loc3_ = param1.weaponSoul % 100;
            if(_loc3_ <= 0)
            {
               _loc3_ = 0;
            }
            else if(_loc3_ < 5)
            {
               _loc3_ = 1;
            }
            else if(_loc3_ < 10)
            {
               _loc3_ = 2;
            }
            else
            {
               _loc3_ = 3;
            }
            return int(_loc3_ == 0 ? 0 : Math.floor(param1.weaponSoul / 100) * 100 + _loc3_ + 30000);
         }
         return m_defaultWaterProof;
      }
      
      protected function onSwitchMap(param1:GameEvent) : void
      {
         var _loc2_:* = null;
         if(!checkSelfCanShowWaterSoul())
         {
            removeTopPetFromRole(GameData.me);
         }
         else
         {
            checkAndAddTopPet(GameData.me);
         }
      }
      
      public function checkAndAddTopPet(param1:RoleData) : void
      {
         if(!(param1 is PlayerData && (param1 as PlayerData).siteType == 1))
         {
            if(getWeaponSoul(param1) != 0)
            {
               addTopPetToRole(param1);
            }
         }
      }
      
      private function addTopPetToRole(param1:RoleData, param2:int = -1) : void
      {
         if(!checkSelfCanShowWaterSoul())
         {
            return;
         }
         if(m_petList.getValue(param1.id))
         {
            return;
         }
         var _loc4_:TopPet = getOrCreateTopPet(param1.id);
         var _loc3_:PetData = new PetData();
         _loc3_.aiStatus = 3;
         _loc3_.actID = 3;
         if(param2 == -1)
         {
            _loc3_.soulID = getWeaponSoul(param1);
         }
         else
         {
            _loc3_.soulID = param2;
         }
         _loc3_.resetPetData(param1,"",2);
         _loc3_.titleName = "";
         _loc4_.reset(_loc3_);
         m_petList.put(param1.id,_loc4_);
         showOrHideWaterSoul(true,param1.id);
      }
      
      public function removeTopPetFromRole(param1:IroleData) : void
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
         var _loc3_:TopPet = null;
         if(m_petList.getValue(param2))
         {
            _loc3_ = m_petList.getValue(param2) as TopPet;
            _loc3_.showOrHide(param1);
         }
      }
      
      private function checkSelfCanShowWaterSoul() : Boolean
      {
         return staticCFG.currentFightArea != 0;
      }
      
      private function getOrCreateTopPet(param1:int) : TopPet
      {
         var _loc2_:TopPet = null;
         if(m_petList.getValue(param1))
         {
            _loc2_ = m_petList.getValue(param1);
         }
         else
         {
            _loc2_ = MotionObjectPool.getObject(TopPet);
         }
         return _loc2_;
      }
      
      public function getExistedTopPet(param1:int) : TopPet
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

