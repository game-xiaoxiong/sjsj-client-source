package ui.adventureUnify
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.room.RoomControl;
   import cookie.CacheData;
   import data.Adventure.AdventureModel;
   import event.GameEvent;
   import func.gradualOpen.GradualOpenModule;
   import func.nation.UnitedNationsModule;
   import module.ModuleWithProgressBar;
   import net.protocol.adventure.Send;
   import ui.PopUpControl;
   import ui.adventure.AdventureMapContorl;
   import utils.DateManage;
   
   public class AdventureUnifyControl extends ModuleWithProgressBar
   {
      
      private static var m_instance:AdventureUnifyControl;
      
      private var m_map:AdventureUnifyMap;
      
      private var m_hint:AdventureUnifyHint;
      
      private var m_hasGetAdventureList:Boolean;
      
      public var m_showMask:Boolean;
      
      public function AdventureUnifyControl()
      {
         super();
         if(m_instance)
         {
            throw Error("单例");
         }
      }
      
      public static function getInstance() : AdventureUnifyControl
      {
         if(!m_instance)
         {
            m_instance = new AdventureUnifyControl();
         }
         return m_instance;
      }
      
      override public function init() : void
      {
         if(!this.m_isComplete && !this.m_isLoading)
         {
            m_barType = 2;
            loadSwf("Shipping_tips",false);
            loadSwf("Unify_WorldMap_Res");
         }
      }
      
      override public function onloadingCompleted() : void
      {
         super.onloadingCompleted();
         m_map = new AdventureUnifyMap();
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
         if(UnitedNationsModule.getInstance().priData[1] == 0)
         {
            UnitedNationsModule.getInstance().openChoosePanel(2);
            return;
         }
         AdventureMapContorl.ADVENTURE_MAP_TYPE = 1;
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
         if(UnitedNationsModule.getInstance().priData[1] == 0)
         {
            UnitedNationsModule.getInstance().openChoosePanel(2);
            return;
         }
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
      
      public function openUnifyHint() : void
      {
         var _loc1_:int = int(DateManage.getInstance().getCheckedTime().dateUTC);
         if(_loc1_ == CacheData.getInstance().UnifyTalkState)
         {
            return;
         }
         CacheData.getInstance().UnifyTalkState = _loc1_;
         if(!m_hint)
         {
            m_hint = new AdventureUnifyHint();
         }
         if(!m_hint.isPopUp)
         {
            m_hint.show();
         }
      }
   }
}

