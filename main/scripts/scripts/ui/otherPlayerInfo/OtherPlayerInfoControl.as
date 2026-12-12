package ui.otherPlayerInfo
{
   import cfg.Global;
   import control.compete.CompeteModule;
   import data.IroleData;
   import data.PlayerData;
   import data.otherPlayerInfo.OtherPlayerInfoModel;
   import data.soul.SoulSlotData;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.IEventDispatcher;
   import flash.events.MouseEvent;
   import flash.utils.ByteArray;
   import func.barracks.data.GodCampIconConfigData;
   import func.barracks.data.GodCampIconConfigDataItem;
   import func.barracks.data.GodCampIconOtherData;
   import net.protocol.playerInfo.Send;
   import ui.PopUpControl;
   import ui.evaluate.TeamEvaluateControl;
   import ui.prompt.PromptControl;
   import utils.HashMap;
   
   public class OtherPlayerInfoControl extends EventDispatcher
   {
      
      public static var sports_info_type:int;
      
      private static var m_instance:OtherPlayerInfoControl;
      
      private static var m_otherPlayerPanel:OtherPlayerPanel;
      
      private var m_panelHashMap:HashMap;
      
      private var role:PlayerData;
      
      private var gettedMedalIds:Array = [];
      
      private var newMedalIds:Array = [];
      
      private var basePlayerSign:Boolean = false;
      
      private var baseSoulSign:Boolean = false;
      
      private var baseMedalSign:Boolean = false;
      
      private var m_preventOpenId:int = 0;
      
      public function OtherPlayerInfoControl(param1:IEventDispatcher = null)
      {
         super(param1);
         if(m_instance)
         {
            throw Error("单例");
         }
      }
      
      public static function getInstance() : OtherPlayerInfoControl
      {
         if(!m_instance)
         {
            m_instance = new OtherPlayerInfoControl();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(m_otherPlayerPanel.isPopUp == false)
         {
            m_otherPlayerPanel.x = 50;
            m_otherPlayerPanel.y = 0;
            m_otherPlayerPanel.openInit();
            PopUpControl.addPopUp(m_otherPlayerPanel);
         }
         m_otherPlayerPanel.updateInfo();
      }
      
      public function showPlayerInfo(param1:IroleData, param2:int = 0) : void
      {
         if(param1.id <= 0)
         {
            PromptControl.getInstance().autoDestroyText("该玩家不存在,无法获取玩家信息");
            return;
         }
         if(param2 == 0)
         {
            role = new PlayerData();
            role.id = param1.id;
            role.name = param1.name;
         }
         basePlayerSign = false;
         baseSoulSign = false;
         baseMedalSign = false;
         Send.sendRequestPlayerInfo(param1.id,param2);
      }
      
      public function requestPlayerInfo(param1:int, param2:int) : void
      {
      }
      
      private function init() : void
      {
         m_panelHashMap = new HashMap();
         m_otherPlayerPanel = new OtherPlayerPanel();
         m_otherPlayerPanel.addEventListener("click",switchWindowToTop);
         Global.g_NetEvents.addEventListener("GAME_SCENETYPE_SUCCESS_CHANGE",onSwitchMap);
      }
      
      private function switchWindowToTop(param1:MouseEvent) : void
      {
         PopUpControl.switchWindowToTop(m_otherPlayerPanel);
      }
      
      private function onSwitchMap(param1:Event) : void
      {
         closePanel();
      }
      
      public function resetPlayerData(param1:int, param2:Array, param3:int, param4:String, param5:GodCampIconOtherData, param6:String = "", param7:Array = null) : void
      {
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:GodCampIconConfigDataItem = null;
         if(!role || role.id != param1)
         {
            return;
         }
         basePlayerSign = true;
         role.name = param4;
         role.oldName = param6;
         role.oldNameArr = param7;
         _loc8_ = 0;
         while(_loc8_ < param2.length)
         {
            role.updateAttr(param2[_loc8_][0],param2[_loc8_][1]);
            _loc8_++;
         }
         role.godCampId = param5.godCampId;
         role.godCampLv = param5.godCampLv;
         role.godCampMemberType = param5.godCampMemberType;
         role.godCampName = param5.godCampName;
         role.currentIcon = [];
         _loc9_ = 0;
         while(_loc9_ < param5.currentIcon.length)
         {
            _loc10_ = GodCampIconConfigData.getInstance().getItem(param5.currentIcon[_loc9_]);
            if(_loc10_)
            {
               role.currentIcon[_loc9_] = _loc10_.res;
            }
            else
            {
               role.currentIcon[_loc9_] = 0;
            }
            _loc9_++;
         }
         OtherPlayerInfoModel.getInstance().saveRole(role);
         if(basePlayerSign && baseSoulSign && baseMedalSign)
         {
            if(!m_otherPlayerPanel)
            {
               init();
            }
            this.openPanel();
         }
      }
      
      public function resetPlayerSportsData(param1:int, param2:int, param3:int) : void
      {
         OtherPlayerInfoModel.getInstance().sportsTodayScore = param2;
         OtherPlayerInfoModel.getInstance().sportsTotalScore = param3;
         switch(sports_info_type - 1)
         {
            case 0:
               if(m_otherPlayerPanel)
               {
                  m_otherPlayerPanel.updateSportsInfo(param2,param3);
               }
               break;
            case 1:
               TeamEvaluateControl.getInstance().evaluateData.getSportsScore(param1,param2,param3);
               break;
            case 2:
               CompeteModule.getInstance().competeEvaluateData.getSportsData(param1,param2,param3);
         }
      }
      
      public function resetSoulInfo(param1:int, param2:SoulSlotData) : void
      {
         if(!role || role.id != param1)
         {
            return;
         }
         baseSoulSign = true;
         OtherPlayerInfoModel.getInstance().saveSoul(param2);
         if(basePlayerSign && baseSoulSign && baseMedalSign)
         {
            if(!m_otherPlayerPanel)
            {
               init();
            }
            this.openPanel();
         }
      }
      
      public function resetMedalData(param1:ByteArray) : void
      {
         var _loc3_:int = param1.readInt();
         if(_loc3_ == -1)
         {
            PromptControl.getInstance().autoDestroyText("该玩家不在线 ,无法获取玩家信息");
            return;
         }
         if(!role || role.id != _loc3_)
         {
            return;
         }
         baseMedalSign = true;
         gettedMedalIds = [];
         newMedalIds = [];
         var _loc4_:int = param1.readInt();
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < _loc4_)
         {
            gettedMedalIds.push(param1.readInt());
            _loc2_++;
         }
         _loc4_ = param1.readInt();
         if(_loc4_ != 3)
         {
            return;
         }
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            newMedalIds.push(param1.readInt());
            _loc2_++;
         }
         OtherPlayerInfoModel.getInstance().saveGettedMedalIds(gettedMedalIds);
         OtherPlayerInfoModel.getInstance().saveNewMedalIds(newMedalIds);
         OtherPlayerInfoModel.getInstance().saveMedalPoint(param1.readInt());
         if(basePlayerSign && baseSoulSign && baseMedalSign)
         {
            if(!m_otherPlayerPanel)
            {
               init();
            }
            this.openPanel();
         }
      }
      
      public function closePanel() : void
      {
         if(m_otherPlayerPanel.isPopUp == true)
         {
            PopUpControl.removePopUp(m_otherPlayerPanel,{
               "scaleX":1,
               "scaleY":1
            },0.2);
         }
         role = null;
      }
   }
}

