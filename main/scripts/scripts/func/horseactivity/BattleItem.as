package func.horseactivity
{
   import cfg.Global;
   import control.prompt.PromptWindowControl;
   import data.Adventure.AdventureData;
   import data.Adventure.AdventureModel;
   import data.GameData;
   import event.GameEvent;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import func.chengong.ChenGongController;
   import net.protocol.chengong.ChenGongSend;
   import ui.activity.PromptMsgCanCallBack;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   
   public class BattleItem
   {
      
      private var m_mcView:MovieClip;
      
      private var m_vecReward:Vector.<F_absGrid>;
      
      private var m_txtStarNum:F_label;
      
      private var m_btnBattle:F_button;
      
      private var m_index:int;
      
      private var m_mcDes:MovieClip;
      
      private var m_btnRec:F_button;
      
      public function BattleItem(param1:int, param2:MovieClip)
      {
         super();
         m_index = param1;
         m_mcView = param2;
         initItem();
      }
      
      private function initItem() : void
      {
         var _loc1_:int = 0;
         m_vecReward = new Vector.<F_absGrid>();
         _loc1_ = 0;
         while(_loc1_ < 1)
         {
            m_vecReward.push(new F_absGrid(_loc1_,m_mcView["fla_mcReward" + _loc1_]));
            _loc1_++;
         }
         ChenGongController.instance.updateRewardList(m_index + 1,m_vecReward);
         m_txtStarNum = new F_label(m_mcView["fla_txtNum"]);
         m_txtStarNum.text = ChenGongController.instance.getAlpacaXMLStr(m_index + 1,"Pass");
         m_btnBattle = new F_button(m_mcView["fla_btnBattle"]);
         m_btnBattle.addEventListener("click",onClick);
         m_btnRec = new F_button(m_mcView["fla_btnReward"]);
         m_btnRec.addEventListener("click",onRecClick);
         m_btnRec.visible = false;
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc2_:int = int(GameData.me.soulID);
         if(HorseData.getInstance().isHasReward())
         {
            onShowGetreward();
            return;
         }
         HorseController.getInstance().onCloseBattleChoose();
         HorseData.getInstance().iCurSeletedBattleIndex = m_index;
         Global.g_NetEvents.addEventListener("GAME_SWITCH_INSTANCE_TO_CITY_SUCCESS",exitToWorld);
         ChenGongController.instance.onCloseBattleChoose();
         ChenGongController.instance.iCurSeletedBattleIndex = m_index + 1;
      }
      
      private function exitToWorld(param1:GameEvent) : void
      {
         Global.g_NetEvents.removeEventListener("GAME_SWITCH_INSTANCE_TO_CITY_SUCCESS",exitToWorld);
      }
      
      private function onShowGetreward() : void
      {
         var _loc2_:String = null;
         var _loc1_:PromptMsgCanCallBack = null;
         _loc2_ = "你有奖励未领取，请领取后再开始游戏哦";
         _loc1_ = new PromptMsgCanCallBack(_loc2_,"提示",1);
         PromptWindowControl.getInstance().prompt(_loc1_);
      }
      
      private function onRecClick(param1:MouseEvent) : void
      {
         var _loc2_:int = ChenGongController.instance.getBattleIdByIndex(m_index);
         ChenGongSend.requestHorseRewardData(_loc2_);
      }
      
      public function updateData() : void
      {
         var _loc3_:int = int(ChenGongController.instance.getAlpacaXMLStr(m_index + 1,"PassId"));
         var _loc1_:int = ChenGongController.instance.getBattleRewardBtnState(_loc3_);
         if(_loc1_ == 2)
         {
            m_btnRec.appGrey(false);
         }
         else
         {
            m_btnRec.appGrey(true);
         }
         var _loc2_:AdventureData = AdventureModel.getInstance().getDataById(_loc3_);
         if(_loc2_.enabled)
         {
            m_btnBattle.appGrey(false);
            return;
         }
         m_btnBattle.appGrey(true);
      }
   }
}

