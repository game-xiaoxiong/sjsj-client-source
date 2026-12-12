package func.horseactivity
{
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import net.protocol.chengong.ChenGongSend;
   import net.protocol.horse.HorseSend;
   import ui.activity.PromptMsgCanCallBack;
   
   public class HorseController
   {
      
      private static var m_instance:HorseController;
      
      private var m_horsePanel:HorsePanel;
      
      private var m_horseEnterBtn:HorseEnter;
      
      public function HorseController()
      {
         super();
      }
      
      public static function getInstance() : HorseController
      {
         if(m_instance == null)
         {
            m_instance = new HorseController();
            HorseData.getInstance();
         }
         return m_instance;
      }
      
      public function openHorsePanel() : void
      {
         if(m_horsePanel == null)
         {
            m_horsePanel = new HorsePanel();
         }
         if(!m_horsePanel.isPopUp)
         {
            m_horsePanel.show();
         }
         ChenGongSend.requestHorsetData();
      }
      
      public function onCloseBattleChoose() : void
      {
         if(m_horsePanel)
         {
            m_horsePanel.onCloseBattleChoose();
         }
      }
      
      public function updateBattle() : void
      {
         if(m_horsePanel && m_horsePanel.isPopUp)
         {
            m_horsePanel.updateBattle();
         }
      }
      
      public function refreshTime() : void
      {
         if(m_horsePanel && m_horsePanel.isPopUp)
         {
            m_horsePanel.refreshTime();
         }
      }
      
      public function updateData() : void
      {
         if(m_horsePanel && m_horsePanel.isPopUp)
         {
            m_horsePanel.updateData();
         }
      }
      
      public function addEnter(param1:MovieClip) : void
      {
         m_horseEnterBtn = new HorseEnter(param1);
      }
      
      public function updateEnter() : void
      {
         if(m_horseEnterBtn)
         {
            m_horseEnterBtn.refresh();
         }
      }
      
      public function horseBroad() : void
      {
         HorseSend.requestHorsePassBattleData(400);
      }
      
      public function getReward() : void
      {
         var _loc1_:int = HorseData.getInstance().getBattleIdByIndex(HorseData.getInstance().iCurSeletedBattleIndex);
         var _loc2_:int = HorseData.getInstance().getBattleRewardState(_loc1_);
         if(_loc2_ != 1)
         {
            HorseSend.requestHorseRewardData(_loc1_);
         }
      }
      
      public function showReward(param1:int) : void
      {
         var _loc2_:String = null;
         var _loc3_:Array = null;
         var _loc7_:String = null;
         var _loc5_:PromptMsgCanCallBack = null;
         var _loc6_:PropBaseData = null;
         var _loc4_:int = HorseData.getInstance().getIndexByBattleId(param1);
         if(_loc4_ >= 0 && _loc4_ < 4)
         {
            _loc2_ = HorseData.getInstance().getKeyByBattleIndex(_loc4_,"RewardList");
            if(_loc2_ == null)
            {
               return;
            }
            _loc3_ = _loc2_.split(/,/);
            _loc7_ = "你获得以下奖励：";
            _loc5_ = new PromptMsgCanCallBack(_loc7_,"提示",1);
            _loc6_ = GameData.g_propList.getProp(int(_loc3_[0]));
            _loc6_.curHeapNum = _loc3_[1];
            _loc5_.pustProp(_loc6_);
            PromptWindowControl.getInstance().prompt(_loc5_);
         }
      }
   }
}

