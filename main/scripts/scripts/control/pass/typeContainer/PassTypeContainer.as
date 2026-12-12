package control.pass.typeContainer
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.pass.passType.IPassType;
   import control.pass.passType.PassTypePreventMonster;
   import control.pass.passType.PassTypeProtect;
   import control.pass.passType.PassTypeTimeOver;
   import data.passData.PassData;
   import data.passData.PassFollowData;
   import data.passData.specialEvent.IPassSpecialEventData;
   import event.GameEvent;
   
   public class PassTypeContainer
   {
      
      public static const EVENT_MONSTER_DIE:int = 0;
      
      public static const EVENT_PLAYER_DIE:int = 1;
      
      public static const EVENT_PLAYER_ALIVE:int = 2;
      
      public static const EVENT_SWITCH_MAP:int = 3;
      
      public static const EVENT_NEXT_WAVE:int = 4;
      
      public static const EVENT_TIME_OVER:int = 5;
      
      public static const EVENT_MONSTER_REACH:int = 6;
      
      public static const EVENT_TARGET_DIE:int = 7;
      
      public static const EVENT_RECEIVE_PARAM:int = 8;
      
      public static const EVENT_PASS_SUCCESS:int = 9;
      
      private var m_follow:PassFollowData;
      
      private var m_specialEventArr:Array;
      
      private var m_currentTypeVec:Vector.<IPassType>;
      
      private var m_passData:PassData;
      
      public function PassTypeContainer(param1:PassFollowData)
      {
         super();
         m_follow = param1;
         m_specialEventArr = [];
         m_currentTypeVec = new Vector.<IPassType>();
      }
      
      public function initType(param1:PassData) : void
      {
         var _loc2_:IPassSpecialEventData = null;
         this.clearSpecialEvent();
         Global.g_NetEvents.addEventListener("GAME_SWITCH_INSTANCE_TO_INSTANCE_SUCCESS",instToInst);
         Global.g_LocalEvents.addEventListener("STORY_SWITCH_MAP",onSwitchMap);
         this.addSpecialEventListener(0,onMonsterDie);
         this.addSpecialEventListener(9,onPassSuccess);
         this.m_passData = param1;
         if(param1 && param1.specialEventArr)
         {
            for each(_loc2_ in param1.specialEventArr)
            {
               switch(int(_loc2_.type))
               {
                  case 0:
                     m_currentTypeVec.push(new PassTypeTimeOver(this.m_passData));
                     break;
                  case 1:
                     m_currentTypeVec.push(new PassTypeProtect(this.m_passData));
                     break;
                  case 2:
                     m_currentTypeVec.push(new PassTypePreventMonster(this.m_passData));
               }
            }
         }
      }
      
      public function onPassSuccess(param1:Array) : void
      {
         this.clearAllType();
      }
      
      private function onSwitchMap(param1:GameEvent) : void
      {
         if(staticCFG.currentFightArea == 0)
         {
            this.clearSpecialEvent();
         }
      }
      
      private function clearSpecialEvent() : void
      {
         this.clearAllType();
         m_specialEventArr = [];
         Global.g_NetEvents.removeEventListener("GAME_SWITCH_INSTANCE_TO_INSTANCE_SUCCESS",instToInst);
         this.removeSpecialEventListener(0);
         this.removeSpecialEventListener(9);
      }
      
      private function clearAllType() : void
      {
         var _loc1_:IPassType = null;
         while(this.m_currentTypeVec.length > 0)
         {
            _loc1_ = this.m_currentTypeVec.pop();
            _loc1_.destroy();
         }
      }
      
      private function removeSpecialEventListener(param1:int) : void
      {
         if(m_specialEventArr[param1])
         {
            m_specialEventArr[param1] = null;
         }
      }
      
      private function addSpecialEventListener(param1:int, param2:Function) : void
      {
         if(!m_specialEventArr[param1])
         {
            m_specialEventArr[param1] = param2;
         }
         else
         {
            trace("重复监听事件");
         }
      }
      
      private function instToInst(param1:GameEvent) : void
      {
         this.m_follow.nextSubScene();
      }
      
      public function actSpecialEvent(param1:int, param2:Array) : void
      {
         if(m_specialEventArr[param1])
         {
            m_specialEventArr[param1](param2);
         }
         for each(var _loc3_:IPassType in this.m_currentTypeVec)
         {
            _loc3_.actSpecialEvent(param1,param2);
         }
      }
      
      protected function onMonsterDie(param1:Array) : void
      {
         Global.g_LocalEvents.dispatchEvent(new GameEvent("STORY_MONSTER_DIE"));
      }
   }
}

