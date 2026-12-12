package ui.adventureBattle
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.room.RoomControl;
   import data.Adventure.AdventureModel;
   import event.GameEvent;
   import func.gradualOpen.GradualOpenModule;
   import module.ModuleWithProgressBar;
   import net.protocol.adventure.Send;
   import ui.PopUpControl;
   import ui.adventure.AdventureMapContorl;
   
   public class AdventureBattleControl extends ModuleWithProgressBar
   {
      
      private static var m_instance:AdventureBattleControl;
      
      private var m_map:AdventureBattleMap;
      
      private var m_hasGetAdventureList:Boolean;
      
      public var m_showMask:Boolean;
      
      public function AdventureBattleControl()
      {
         super();
         if(m_instance)
         {
            throw Error("单例");
         }
      }
      
      public static function getInstance() : AdventureBattleControl
      {
         if(!m_instance)
         {
            m_instance = new AdventureBattleControl();
         }
         return m_instance;
      }
      
      override public function init() : void
      {
         if(!this.m_isComplete && !this.m_isLoading)
         {
            m_barType = 2;
            loadSwf("Shipping_tips",false);
            loadSwf("Battle_WorldMap_Res");
         }
      }
      
      override public function onloadingCompleted() : void
      {
         super.onloadingCompleted();
         m_map = new AdventureBattleMap();
         if(m_isOpen)
         {
            openPanel();
         }
         else
         {
            resetMap(true);
         }
      }
      
      public function resetMap(param1:Boolean = false) : void
      {
         if(m_isComplete == false)
         {
            return;
         }
         if(param1 || Boolean(m_map.isPopUp))
         {
            m_map.openInit();
         }
      }
      
      override public function openPanel() : void
      {
         AdventureMapContorl.ADVENTURE_MAP_TYPE = 2;
         super.openPanel();
         if(m_isComplete == false)
         {
            if(m_isLoading == false)
            {
               init();
            }
            return;
         }
         if(!m_map.isPopUp)
         {
            Send.getAdventureList();
            m_hasGetAdventureList = true;
            m_map.openInit();
            m_map.show();
            Global.g_NetEvents.addEventListener("GAME_SCENETYPE_SUCCESS_CHANGE",onSwitchMap);
         }
         if(RoomControl.getInstance().passRoomList && RoomControl.getInstance().passRoomList.isPopUp)
         {
            PopUpControl.switchWindowToTop(RoomControl.getInstance().passRoomList);
         }
         GradualOpenModule.getInstance().setPreOpenVisible(false);
      }
      
      override public function closePanel() : void
      {
         super.closePanel();
         if(m_isComplete == false)
         {
            return;
         }
         if(m_map.isPopUp)
         {
            m_map.hide();
            Global.g_NetEvents.removeEventListener("GAME_SCENETYPE_SUCCESS_CHANGE",onSwitchMap);
         }
      }
      
      private function onSwitchMap(param1:GameEvent) : void
      {
         if(staticCFG.currentFightArea == 0)
         {
            Send.getAdventureList();
            m_hasGetAdventureList = true;
         }
      }
      
      public function openToPass(param1:int) : void
      {
         this.openPanel();
         if(AdventureModel.getInstance().forceSetTargetByPassId(param1))
         {
            Global.g_LocalEvents.dispatchEvent(new GameEvent("ADVENTURE_TARGET_CHANGE"));
            RoomControl.getInstance().openHallPanel(1);
         }
      }
      
      public function showMask(param1:Boolean) : void
      {
         m_showMask = param1;
         if(m_map)
         {
            m_map.resetMask();
         }
      }
   }
}

