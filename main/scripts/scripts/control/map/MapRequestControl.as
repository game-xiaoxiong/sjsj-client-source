package control.map
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.TimeManage;
   import control.data.DataMapControl;
   import control.events.MapEvent;
   import control.pass.normalPass.NormalPassData;
   import control.player.MoveAllPlayerControl;
   import control.practiceTower.PracticeTowerControl;
   import control.room.RoomControl;
   import data.map.MapData;
   import event.GameEvent;
   import ui.prompt.PromptControl;
   
   public final class MapRequestControl
   {
      
      private static var g_instance:MapRequestControl;
      
      private var cd:int;
      
      public function MapRequestControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单例!");
         }
         init();
      }
      
      public static function getInstance() : MapRequestControl
      {
         if(g_instance == null)
         {
            g_instance = new MapRequestControl();
         }
         return g_instance;
      }
      
      private function init() : void
      {
         initEvents();
         cd = 0;
      }
      
      private function initEvents() : void
      {
         MoveAllPlayerControl.getInstance().addEventListener(MapEvent.MAP_SWITCHID_CHANGE,onMapSwitchIDChange);
      }
      
      private function onMapSwitchIDChange(param1:MapEvent) : void
      {
         var _loc3_:int = param1.mapID;
         if(_loc3_ == 0)
         {
            return;
         }
         var _loc2_:MapData = DataMapControl.getInstance().getMapData(_loc3_);
         if(_loc2_)
         {
            if(!(staticCFG.GameArea == 1 && _loc2_.type == 5))
            {
               if(!(staticCFG.GameArea == 1 && _loc2_.type == 2))
               {
                  if(staticCFG.isCommonArea())
                  {
                     RoomControl.getInstance().openHallPanel(1);
                  }
                  else
                  {
                     requestSwitchMap(_loc2_);
                  }
               }
            }
         }
      }
      
      private function onTimeout() : void
      {
         this.cd = 0;
      }
      
      private function requestSwitchMap(param1:MapData) : void
      {
         var _loc2_:int = 0;
         if(MapSwitchControl.getInstance().isStartToSwitch)
         {
            return;
         }
         if(param1.type == 1 || param1.type == 3)
         {
            if(staticCFG.GameArea == 1)
            {
               Global.g_NetEvents.dispatchEvent(new GameEvent("GAME_REQ_AREA",param1.id));
            }
            else if(staticCFG.GameArea == 3)
            {
               Global.g_NetEvents.dispatchEvent(new GameEvent("PK_PLAYER_ESCAPE"));
            }
         }
         else if(param1.type == 2)
         {
            if(staticCFG.GameArea == 2)
            {
               if(NormalPassData.memberCount > 1)
               {
                  if(RoomControl.getInstance().isInRoom)
                  {
                     if(!RoomControl.getInstance().isRoomOwner && !PracticeTowerControl.getInstance().checkCanEnterNotLeader())
                     {
                        return;
                     }
                  }
               }
               if(NormalPassData.memberCount > 1)
               {
                  _loc2_ = NormalPassData.getDeathCount();
                  if(_loc2_ > 0)
                  {
                     if(cd == 0)
                     {
                        PromptControl.getInstance().autoDestroyText("您有船员处于死亡状态，不能进入下一层，请等待他复活");
                        TimeManage.getInstance().add(2000,this.onTimeout);
                        cd = 1;
                     }
                     return;
                  }
               }
               Global.g_NetEvents.dispatchEvent(new GameEvent("GAME_SWITCH_INSTANCE",param1.id));
            }
            else if(staticCFG.GameArea == 3)
            {
               Global.g_NetEvents.dispatchEvent(new GameEvent("PK_PLAYER_ESCAPE"));
            }
            else
            {
               Global.g_NetEvents.dispatchEvent(new GameEvent("GAME_JOIN_INSTANCE",param1.id));
            }
         }
      }
   }
}

