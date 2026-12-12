package ui.newSoulSkill.forbidden
{
   import cfg.Global;
   import control.JumpToModuleControl;
   import control.gp.GPControl;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import data.soul.SoulSlotXmlData;
   import data.vip.VipEvent;
   import func.handBook.chooseSoul.ChooseSoulPanel;
   import net.protocol.forbidden.CallbackReceiver;
   import net.protocol.forbidden.Send;
   import net.protocol.soul.Send;
   import ui.activity.PromptMsgCanCallBack;
   import ui.newSoulSkill.SoulSkillControl;
   import ui.prompt.PromptControl;
   import utils.StringUtil;
   
   public class ForbiddenSkillControl
   {
      
      private static var g_instance:ForbiddenSkillControl;
      
      private var m_forbiddenInfo:Array;
      
      private var m_panel:ForbiddenSkillList;
      
      private var m_soulBall:PropBaseData;
      
      private var m_skillSlot:int;
      
      private var m_cancelSlot:int;
      
      private var m_equipSoul:int;
      
      private var m_configList:Array;
      
      private var m_queueSoulId:Array;
      
      public function ForbiddenSkillControl()
      {
         super();
         initData();
      }
      
      public static function getInstance() : ForbiddenSkillControl
      {
         if(!g_instance)
         {
            g_instance = new ForbiddenSkillControl();
         }
         return g_instance;
      }
      
      private function initData() : void
      {
         m_forbiddenInfo = [];
         initConfig();
         CallbackReceiver.initRegesters();
      }
      
      public function getForbiddenInfo(param1:String) : Object
      {
         return m_forbiddenInfo[param1];
      }
      
      public function requestForbiddenInfo(param1:String) : void
      {
         if(!m_forbiddenInfo[param1])
         {
            net.protocol.forbidden.Send.requestForbiddenSkills(param1);
         }
      }
      
      public function receiveForbiddenInfo(param1:String, param2:Array, param3:Array) : void
      {
         m_forbiddenInfo[param1] = {
            "soulList":param2,
            "equipList":param3
         };
      }
      
      public function requestEquipSkill(param1:String, param2:String, param3:int) : void
      {
         net.protocol.forbidden.Send.forbiddenEquipSoul(param1,param2,param3);
      }
      
      public function requestCancelSkill(param1:String, param2:int) : void
      {
         m_cancelSlot = param2;
         net.protocol.forbidden.Send.forbiddenCancelSoul(param1,param2);
      }
      
      public function receiveEquipSkillSuccess() : void
      {
         var _loc1_:SoulSlotData = SoulSkillControl.getInstance().getCurrentSoul();
         this.requestForbiddenInfo(_loc1_.ball.specId);
         net.protocol.soul.Send.sendSkillQuick(SoulSkillControl.getInstance().panelData.slot,m_skillSlot + 3,m_skillSlot - 10);
         this.closePanelList();
      }
      
      public function receiveCancelSkillSuccess() : void
      {
         var _loc1_:SoulSlotData = SoulSkillControl.getInstance().getCurrentSoul();
         this.requestForbiddenInfo(_loc1_.ball.specId);
         SoulModel.getInstance().updateSkill(SoulSkillControl.getInstance().panelData.slot,m_cancelSlot - 8,0);
      }
      
      public function get forbiddenBall() : PropBaseData
      {
         return m_soulBall;
      }
      
      public function openPanelList(param1:PropBaseData, param2:int) : void
      {
         if(!m_panel)
         {
            m_panel = new ForbiddenSkillList();
         }
         m_soulBall = param1;
         m_skillSlot = param2;
         m_panel.show();
      }
      
      public function closePanelList() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.hide();
         }
      }
      
      public function openChooseSoulPanel() : void
      {
         ChooseSoulPanel.getInstance().openChooseSoulPanel(chooseOneSoul);
      }
      
      private function closeChooseSoulPanel() : void
      {
         ChooseSoulPanel.getInstance().hide();
      }
      
      public function chooseSoul(param1:int) : void
      {
         var _loc5_:String = null;
         var _loc3_:PromptMsgCanCallBack = null;
         var _loc2_:SoulSlotXmlData = GameData.g_soulKeyBox.getValue(param1);
         if(!_loc2_)
         {
            PromptControl.getInstance().autoDestroyText("武魂配置不存在");
            return;
         }
         if(_loc2_.isGPSoul && GPControl.getInstance().myGPData.vipStatus != 1)
         {
            _loc5_ = "只有GP小武将才能使用GP专属武魂的技能。你是否要马上成为GP？";
            _loc3_ = new PromptMsgCanCallBack(_loc5_,"系统提示",1,onGainGP);
            _loc3_.yesLabel = "快速开通GP";
            _loc3_.tipContent = "温馨提示：GP拥有超过十项特权，升级更快，每周都送大礼包。";
            PromptWindowControl.getInstance().prompt(_loc3_);
            return;
         }
         m_equipSoul = param1;
         var _loc4_:PropBaseData = GameData.g_propList.getProp(m_equipSoul);
         var _loc6_:Array = GameData.g_goodsList.getAllItemsByItemId(m_equipSoul);
         if(_loc6_.length == 0)
         {
            _loc5_ = "学习该技能需要【" + _loc4_.name + "】的指导。你还没有这个武魂，去猎魂殿猎取一个吧？";
            _loc3_ = new PromptMsgCanCallBack(_loc5_,"系统提示",2,goCatchSoul);
            _loc3_.yesLabel = "马上就去";
            _loc3_.noLabel = "稍后再去";
            PromptWindowControl.getInstance().prompt(_loc3_);
            return;
         }
         this.openChooseSoulPanel();
         ChooseSoulPanel.getInstance().resetData(_loc6_,"");
      }
      
      private function onGainGP() : void
      {
         Global.g_LocalEvents.dispatchEvent(new VipEvent("TO_BECOME_GP_EVENT"));
      }
      
      private function goCatchSoul() : void
      {
         this.closePanelList();
         SoulSkillControl.getInstance().closePanel();
         JumpToModuleControl.jumpToCatchSoul(m_equipSoul);
      }
      
      private function chooseOneSoul(param1:PropBaseData) : void
      {
         this.closeChooseSoulPanel();
         if(this.skillSlot == 21)
         {
            if(param1.soulBallLv < 100)
            {
               PromptControl.getInstance().autoDestroyText("镶嵌武魂等级不足100级");
               return;
            }
         }
         this.requestEquipSkill(m_soulBall.specId,param1.specId,m_skillSlot);
      }
      
      public function get skillSlot() : int
      {
         return m_skillSlot;
      }
      
      public function get equipSoul() : int
      {
         return m_equipSoul;
      }
      
      private function initConfig() : void
      {
         var _loc1_:ForbiddenSkill = null;
         m_configList = [];
         m_queueSoulId = [];
         var _loc2_:Object = Global.g_ResourcesManager.getResXMLObject("propTabuSkillLearn");
         for each(var _loc3_:Object in _loc2_)
         {
            if(!(_loc3_ is String))
            {
               _loc1_ = new ForbiddenSkill();
               _loc1_.id = _loc3_["id"];
               _loc1_.forbidID = _loc3_["TabuSoulID"];
               _loc1_.soulID = _loc3_["MountSoulID"];
               _loc1_.type = _loc3_["SkillType"];
               _loc1_.skillList = StringUtil.extractStringToIntArray(_loc3_["skills"]);
               _loc1_.levelList = StringUtil.extractStringToIntArray(_loc3_["MountSoulLevels"]);
               if(m_configList[_loc1_.forbidID] == null)
               {
                  m_configList[_loc1_.forbidID] = [];
                  m_queueSoulId.push(_loc1_.forbidID);
               }
               m_configList[_loc1_.forbidID].push(_loc1_);
            }
         }
         for each(var _loc4_:Array in m_configList)
         {
            _loc4_.sortOn(["id"],16);
         }
      }
      
      public function getIndexOfSoul(param1:int) : int
      {
         return m_queueSoulId.indexOf(param1);
      }
      
      public function getConfig(param1:int) : Array
      {
         return m_configList[param1];
      }
   }
}

