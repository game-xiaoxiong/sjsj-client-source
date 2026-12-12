package ui.soul
{
   import cfg.Global;
   import cfg.staticCFG;
   import data.GameData;
   import data.PlayerData;
   import data.soul.SoulAbilityExtend;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import event.GameEvent;
   import flash.events.EventDispatcher;
   import ui.mainUI.MainUIContorl;
   
   public class SoulForceUnleashedControl extends EventDispatcher
   {
      
      private static var m_instance:SoulForceUnleashedControl;
      
      private var m_panel:SoulForceUnleashed;
      
      private var m_movie:SoulForceUnleashedMovie;
      
      public function SoulForceUnleashedControl()
      {
         super();
         if(m_instance)
         {
            throw Error("单例");
         }
      }
      
      public static function getInstance() : SoulForceUnleashedControl
      {
         if(!m_instance)
         {
            m_instance = new SoulForceUnleashedControl();
         }
         return m_instance;
      }
      
      public function openSoulForce() : void
      {
         if(staticCFG.currentFightArea != 0)
         {
            Global.g_NetEvents.addEventListener("GAME_SCENETYPE_SUCCESS_CHANGE",onScenetypeChange);
            return;
         }
         if(!m_panel)
         {
            m_panel = new SoulForceUnleashed();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
            m_panel.move(105,70);
         }
      }
      
      private function onScenetypeChange(param1:GameEvent) : void
      {
         Global.g_NetEvents.removeEventListener("GAME_SCENETYPE_SUCCESS_CHANGE",onScenetypeChange);
         openSoulForce();
      }
      
      public function closeSoulForce() : void
      {
         if(m_panel.isPopUp)
         {
            m_panel.hide();
         }
      }
      
      public function onSoulForceSuccess(param1:int, param2:int, param3:int) : void
      {
         var _loc4_:PlayerData = GameData.me;
         if(param1 == _loc4_.slotID)
         {
            _loc4_.elementBuffEffect = SoulAbilityExtend.getInstance().getBuffEff(param2,param3);
            _loc4_.elementHurtEffect = SoulAbilityExtend.getInstance().getHitEff(param2,param3);
         }
         var _loc5_:SoulSlotData = SoulModel.getInstance().getSoul(param1);
         _loc5_.ball.setExtendAbility(param2,param3);
         _loc5_.ball.extendAbilityFirst = param2;
      }
      
      public function showMovie(param1:int) : void
      {
         var _loc2_:SoulSlotData = SoulModel.getInstance().getSoul(param1);
         if(_loc2_.ball.getExtendAbilityIndex() > 0)
         {
            SoulModel.getInstance().curShowSoul = _loc2_;
            MainUIContorl.getInstance().selectIndex = 2;
            SoulControl.getInstance().switchTab(2);
         }
      }
   }
}

