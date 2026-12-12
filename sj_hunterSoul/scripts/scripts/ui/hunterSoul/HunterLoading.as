package ui.hunterSoul
{
   import cfg.Global;
   import cfg.staticCFG;
   import data.GameData;
   import data.hunterSoul.HunterData;
   import data.hunterSoul.HunterDataModel;
   import data.loading.LoadingDataModel;
   import event.GameEvent;
   import event.LocalEvent;
   import event.MainUseEvent;
   import flash.events.EventDispatcher;
   import module.StaticModule;
   import net.hunterSoul.HunterSend;
   import net.protocol.switchServer.Send;
   
   public class HunterLoading extends EventDispatcher
   {
      
      private var m_enterMark:Boolean;
      
      public function HunterLoading()
      {
         super();
      }
      
      public function open() : void
      {
         LoadingDataModel.getInstance().updateOtherSoulId(HunterPalace.getData().itemId,HunterPalace.getData().level);
         StaticModule.fightLoadingControl.namespace1::pushBodyRes(HunterPalace.getData().itemId);
         StaticModule.fightLoadingControl.namespace1::pushBodyRes(GameData.me.soulID);
         StaticModule.fightLoadingControl.namespace1::start(this.onLoadingCompleted,true);
      }
      
      private function onLoadingCompleted() : void
      {
         var _loc1_:HunterData = null;
         _loc1_ = HunterPalace.getData();
         HunterDataModel.getInstance().selectedSoulId = _loc1_.itemId;
         var _loc2_:int = 0;
         HunterSend.sendEnter(_loc1_.passID,_loc1_.sceneID,_loc1_.itemId,_loc2_);
         this.m_enterMark = false;
         Global.g_LocalEvents.addEventListener(GameEvent.NEW_GUIDE_FIGHT_LOADING_CLOSE,this.onCloseLoadingEnd);
         Global.g_LocalEvents.addEventListener(GameEvent.STORY_SWITCH_MAP,this.onSwitchMapSuccess);
      }
      
      private function onCloseLoadingEnd(param1:GameEvent) : void
      {
         if(staticCFG.currentFightArea == staticCFG.HUNTER_MODE)
         {
            Global.g_LocalEvents.dispatchEvent(new MainUseEvent(MainUseEvent.OPEN_TO_MAIN,MainUseEvent.SHOW_SOUL_TALK,[HunterPalace.getData().itemId,HunterPalace.getData().soulTalk]));
            Global.g_LocalEvents.removeEventListener(GameEvent.NEW_GUIDE_FIGHT_LOADING_CLOSE,this.onCloseLoadingEnd);
         }
      }
      
      private function onLinkFightServerSuccess(param1:LocalEvent) : void
      {
         Global.g_LocalEvents.removeEventListener(LocalEvent.HUNT_SOUL_LINK_FIGHTSERVER_SUCCESS,this.onLinkFightServerSuccess);
         Send.requestHuntSounlEnterFightServer(param1.Parameter[0] as String,param1.Parameter[1] as String);
         Global.g_LocalEvents.addEventListener(LocalEvent.HUNT_SOUL_RETURN_GAME_SERVER,this.onReturnGameServer);
      }
      
      private function onReturnGameServer(param1:LocalEvent) : void
      {
         Global.g_LocalEvents.removeEventListener(LocalEvent.HUNT_SOUL_RETURN_GAME_SERVER,this.onReturnGameServer);
         sj_hunterSoul.getInstance().openPanel();
      }
      
      private function onSwitchMapSuccess(param1:GameEvent) : void
      {
         if(staticCFG.currentFightArea == staticCFG.HUNTER_MODE)
         {
            this.m_enterMark = true;
            StaticModule.fightLoadingControl.namespace1::closeMe();
            Global.g_LocalEvents.dispatchEvent(new GameEvent(GameEvent.NEW_GUIDE_HUNTER_SOUL_ENTER_PASS));
            return;
         }
         if(staticCFG.currentFightArea == 0 && this.m_enterMark)
         {
            Global.g_LocalEvents.removeEventListener(GameEvent.STORY_SWITCH_MAP,this.onSwitchMapSuccess);
            sj_hunterSoul.getInstance().openPanel();
            this.m_enterMark = false;
            Global.g_LocalEvents.dispatchEvent(new GameEvent(GameEvent.NEW_GUIDE_HUNTER_SOUL_RETURN));
            return;
         }
         Global.g_LocalEvents.removeEventListener(GameEvent.STORY_SWITCH_MAP,this.onSwitchMapSuccess);
         this.m_enterMark = false;
      }
   }
}

namespace namespace1 = "ui.loading:IFightLoading";
