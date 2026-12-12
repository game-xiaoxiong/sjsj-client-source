package func.kingdom.other
{
   import cfg.Global;
   import control.DelayManage;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.PlayerData;
   import data.propData.PropBaseData;
   import data.vip.VipEvent;
   import func.kingdom.KingdomModule;
   import func.kingdom.PlayerKingdomControl;
   import func.kingdom.data.KingdomDataControl;
   import func.kingdom.donateRank.KingdomDonateControl;
   import func.kingdom.donateRank.MoonCakeDonateStoneHint;
   import net.protocol.kingdom.KingdomSend;
   import ui.activity.PromptMsgCanCallBack;
   import utils.DateManage;
   import utils.HashMap;
   
   public class OtherKingdomModule
   {
      
      private static var g_instance:OtherKingdomModule;
      
      private static const CD:int = 2;
      
      private var m_view:OtherKingdomView;
      
      private var m_currentShowId:int;
      
      private var m_preShowId:int;
      
      private var m_waitTeam:HashMap;
      
      private var m_notCreateArr:Array = [];
      
      private var m_preRequestTime:int;
      
      private var m_donateHint:MoonCakeDonateStoneHint;
      
      private var m_donatePlayer:PlayerData;
      
      private var m_donateTimes:int;
      
      public function OtherKingdomModule()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         m_waitTeam = new HashMap();
      }
      
      public static function getInstance() : OtherKingdomModule
      {
         if(!g_instance)
         {
            g_instance = new OtherKingdomModule();
         }
         return g_instance;
      }
      
      public function get currentShowId() : int
      {
         return m_currentShowId;
      }
      
      public function openView(param1:int) : void
      {
         if(!m_view)
         {
            m_view = new OtherKingdomView();
            Global.g_LocalEvents.addEventListener("StatusUpdate",onGpStatusChange);
         }
         m_view.show();
         this.setCurrentShowId(param1);
      }
      
      protected function onGpStatusChange(param1:VipEvent) : void
      {
         updateChildFunc();
      }
      
      public function closeView() : void
      {
         if(m_view && m_view.isPopUp)
         {
            m_view.hide();
         }
      }
      
      public function updateFriendPanel() : void
      {
         if(m_view && m_view.isPopUp)
         {
            m_view.updateFriendPanel();
         }
      }
      
      public function setAllBuildingFireVisible(param1:Boolean) : void
      {
         m_view.setAllBuildingFireVisible(param1);
      }
      
      public function onCloseView() : void
      {
         this.m_currentShowId = 0;
         m_preShowId = 0;
      }
      
      public function setCurrentShowId(param1:int, param2:Boolean = true) : void
      {
         if(m_currentShowId != param1)
         {
            if(param2)
            {
               m_preShowId = m_currentShowId;
            }
            else
            {
               m_preShowId = param1;
            }
            m_currentShowId = param1;
            if(!PlayerKingdomControl.getInstance().getDataById(m_currentShowId))
            {
               m_waitTeam.put(param1,param1);
               this.requestAllData(param1);
            }
            else if(param2)
            {
               this.requestAllData(param1);
            }
            if(m_view)
            {
               m_view.setPlayerId(m_currentShowId,param2);
            }
         }
      }
      
      public function getCurShowPlayer() : PlayerData
      {
         var _loc1_:OtherKingdomData = PlayerKingdomControl.getInstance().getDataById(m_currentShowId);
         if(_loc1_)
         {
            return _loc1_.playerData;
         }
         return null;
      }
      
      private function requestAllData(param1:int) : void
      {
         m_notCreateArr[param1] = false;
         if(!DateManage.getInstance().checkIsInCD(m_preRequestTime,2))
         {
            KingdomSend.requestAllData(param1);
            m_preRequestTime = DateManage.getInstance().getTime().time / 1000;
         }
         else
         {
            DelayManage.getInstance().doDelay(2 * 1000,requestAllData,param1);
         }
      }
      
      public function update(param1:int = 0) : void
      {
         if(param1 != 0 && param1 != m_currentShowId)
         {
            return;
         }
         if(this.m_view && this.m_view.isPopUp)
         {
            this.m_view.update();
         }
      }
      
      public function receiveAllData(param1:int) : void
      {
         if(param1 == GameData.g_id)
         {
            KingdomModule.getInstance().receiveAllData();
         }
         else
         {
            m_waitTeam.remove(param1);
            if(this.m_currentShowId == param1)
            {
               this.update();
            }
         }
      }
      
      public function reRequestAllData(param1:int, param2:int) : void
      {
         var _loc3_:PromptMsgCanCallBack = null;
         if(param1 == GameData.g_id)
         {
            KingdomModule.getInstance().reRequestAllData();
         }
         else if(this.m_currentShowId == param1)
         {
            if(param2 == -5)
            {
               this.m_notCreateArr[param1] = true;
               _loc3_ = new PromptMsgCanCallBack("该小武将尚未收复城池，不能参观!","系统提示",3);
               PromptWindowControl.getInstance().prompt(_loc3_);
               if(this.m_preShowId != 0)
               {
                  this.setCurrentShowId(this.m_preShowId,false);
                  this.m_view.update();
               }
               else
               {
                  this.closeView();
               }
            }
            else
            {
               DelayManage.getInstance().doDelay(2000,reRequest);
            }
         }
      }
      
      public function isPlayerKingdomNotCreate(param1:int) : Boolean
      {
         return this.m_notCreateArr[param1];
      }
      
      private function reRequest() : void
      {
         requestAllData(this.m_currentShowId);
      }
      
      public function donateStone() : void
      {
         var _loc1_:PromptMsgCanCallBack = null;
         var _loc2_:String = null;
         if(KingdomDataControl.kingdom_status != 4)
         {
            showDonateHint();
            return;
         }
         m_donateTimes = KingdomDonateControl.getInstance().getMyDonateTimes();
         if(m_donateTimes >= 10)
         {
            _loc2_ = "每个小武将每天捐献的次数限制为10次，今天你已经捐完10次了，请明天再接再厉。";
            _loc1_ = new PromptMsgCanCallBack(_loc2_,"系统提示",3);
            _loc1_.yesLabel = "明天再来";
            PromptWindowControl.getInstance().prompt(_loc1_);
         }
         else if(KingdomDonateControl.getInstance().checkDonatedByPid(m_currentShowId))
         {
            _loc2_ = "每天只能给同一个小武将捐献一次，今天你已经给TA捐献过了，请明天再来吧~";
            _loc1_ = new PromptMsgCanCallBack(_loc2_,"系统提示",3);
            _loc1_.yesLabel = "明天再来";
            PromptWindowControl.getInstance().prompt(_loc1_);
         }
         else if(KingdomDataControl.getInstance().getResNumByType(33) < 50)
         {
            _loc2_ = "捐赠一次所需石料为50。<br>你的石料不足，可以从你的采石场中获得石料。";
            _loc1_ = new PromptMsgCanCallBack(_loc2_,"系统提示",3);
            _loc1_.yesLabel = "我知道了";
            PromptWindowControl.getInstance().prompt(_loc1_);
         }
         else
         {
            showDonateHint();
         }
      }
      
      public function donateSuccess() : void
      {
         var _loc3_:String = "为【" + m_donatePlayer.name + "】的圣坛捐赠成功，今日剩余捐赠次数" + (9 - m_donateTimes);
         var _loc1_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc3_,"系统提示",3);
         _loc1_.yesLabel = "我知道了";
         var _loc2_:PropBaseData = GameData.g_propList.getProp(30047);
         _loc2_.curHeapNum = 50;
         _loc1_.pustProp(_loc2_);
         _loc2_ = GameData.g_propList.getProp(33);
         _loc2_.curHeapNum = 5;
         _loc1_.pustProp(_loc2_);
         _loc1_.tipContent = "每天只能给同一个人捐献一次。";
         PromptWindowControl.getInstance().prompt(_loc1_);
         KingdomDonateControl.getInstance().donateOnePlayer(m_donatePlayer.id);
         this.update(m_donatePlayer.id);
      }
      
      private function showDonateHint() : void
      {
         if(!m_donateHint)
         {
            m_donateHint = new MoonCakeDonateStoneHint();
         }
         m_donatePlayer = PlayerKingdomControl.getInstance().getDataById(m_currentShowId).playerData;
         m_donateHint.donateOnePlayer(m_donatePlayer);
      }
      
      public function requestMoonCakeData() : void
      {
         KingdomSend.requestMoonCakeData();
      }
      
      public function updateChildFunc() : void
      {
         var _loc1_:OtherKingdomData = null;
         if(m_view && m_view.isPopUp)
         {
            _loc1_ = PlayerKingdomControl.getInstance().getDataById(m_currentShowId);
            m_view.updateChildFunc(_loc1_);
         }
      }
   }
}

