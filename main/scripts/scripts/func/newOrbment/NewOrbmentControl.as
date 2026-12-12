package func.newOrbment
{
   import cfg.Global;
   import data.ButtonLogCfg;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.skill.SkillData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import event.LocalEvent;
   import func.gradualOpen.GradualOpenModule;
   import func.mission.MissionModule;
   import func.newOrbment.Imprint.NewOrbmentImprintHint;
   import func.newOrbment.StoneShow.NewOrbmentStoneChoosePanel;
   import func.newOrbment.Synth.NewOrbmentSkillHint;
   import func.newOrbment.Synth.NewOrbmentSynthPanel;
   import func.newOrbment.levelUp.NewOrbmentSlotLevelUp;
   import func.newOrbment.wakeUp.NewOrbmentWakeUpHint;
   import func.orbment.OneOrbmentSynth;
   import func.orbment.OrbmentConfig;
   import func.orbment.OrbmentModule;
   import func.orbment.skill.OrbmentSkillConfig;
   import func.zhenZhangLiao.ZhenZhangLiaoSend;
   import net.protocol.newTask.Send;
   import net.protocol.orbment.Send;
   import ui.prompt.PromptControl;
   import utils.CommonUtils;
   
   public class NewOrbmentControl
   {
      
      public static const ORBMENT_REFRESH_ALL:int = 0;
      
      public static const ORBMENT_REFRESH_PAGE_SKILL:int = 1;
      
      public static const ORBMENT_REFRESH_PAGE_SYNTH:int = 2;
      
      public static const ORBMENT_REFRESH_PAGE_RESOLVE:int = 3;
      
      public static const ORBMENT_REFRESH_RESOLVE:int = 10;
      
      public static const ORBMENT_REFRESH_SKILL:int = 11;
      
      public static const ORBMENT_REFRESH_INLAY:int = 12;
      
      public static const ORBMENT_REFRESH_UPGRADE:int = 13;
      
      public static const ORBMENT_REFRESH_SYNTH:int = 14;
      
      public static const ORBMETN_REFRESH_SOUL:int = 15;
      
      public static const ORBMENT_REFRESH_ATTR:int = 16;
      
      public static const ORBMENT_REFRESH_SEPITH:int = 17;
      
      public static const ORBMENT_REFRESH_TOBECHANGE:int = 18;
      
      private static var g_instance:NewOrbmentControl;
      
      private var m_panel:NewOrbmentPanel;
      
      private var m_panelData:NewOrbmentPanelData;
      
      private var m_synthPanel:NewOrbmentSynthPanel;
      
      private var m_skillHint:NewOrbmentSkillHint;
      
      private var m_wakeUpHint:NewOrbmentWakeUpHint;
      
      private var m_imprintHint:NewOrbmentImprintHint;
      
      private var m_hasBackUp:Boolean;
      
      private var m_stonePanel:NewOrbmentStoneChoosePanel;
      
      private var m_slotLevelUp:NewOrbmentSlotLevelUp;
      
      private var m_isOrbmentTaskOpen:Boolean = true;
      
      public var isWeaponInlay:Boolean;
      
      public var imprintSkillName:String;
      
      private var skillCfgList:Object;
      
      private var m_specialStonePanel:NewOrbmentSpecialStonePanel;
      
      private var m_wakeUpStonePanel:NewOrbmentWakeUpStonePanel;
      
      public function NewOrbmentControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         initData();
         initSkillCFG();
      }
      
      public static function getInstance() : NewOrbmentControl
      {
         if(!g_instance)
         {
            g_instance = new NewOrbmentControl();
         }
         return g_instance;
      }
      
      private function initData() : void
      {
         m_panel = new NewOrbmentPanel();
         m_panelData = new NewOrbmentPanelData();
      }
      
      public function openOrbmentPanel() : void
      {
         if(m_panel.isPopUp)
         {
            m_panel.refresh();
         }
         else
         {
            m_panel.cleanResolve();
            changeSlot(GameData.me.slotID);
            m_panelData.synthKind = 0;
            m_panelData.skillKind = 0;
            MissionModule.getInstance().openOrCloseTaskList(false);
            GradualOpenModule.getInstance().setPreOpenVisible(false);
            Global.g_LocalEvents.dispatchEvent(new LocalEvent("SYS_MARK_BUTTON_CLICK",[ButtonLogCfg.Orbment]));
            m_panel.show();
         }
         OrbmentModule.getInstance().orbmentUseWay = 0;
         OrbmentModule.getInstance().cacheorbmentUseGet = "";
      }
      
      public function set isOrbmentTaskOpen(param1:Boolean) : void
      {
         this.m_isOrbmentTaskOpen = param1;
         if(this.m_panel && this.m_panel.isPopUp)
         {
            this.m_panel.resetOrbmentTask();
         }
      }
      
      public function get isOrbmentTaskOpen() : Boolean
      {
         return this.m_isOrbmentTaskOpen;
      }
      
      public function closeOrbmentPanel() : void
      {
         requestSave();
         if(m_panel.isPopUp)
         {
            m_panel.hide();
         }
         this.closeStonePanel();
         this.closeUpgradePanel();
         this.closeSynthPanel();
      }
      
      public function openGuide(param1:int) : void
      {
         if(m_panel.isPopUp)
         {
            m_panel.openGuide(param1);
         }
      }
      
      public function openSynthPanel(param1:int) : void
      {
         if(!m_synthPanel)
         {
            m_synthPanel = new NewOrbmentSynthPanel();
         }
         m_synthPanel.setTargetId(param1);
         m_synthPanel.show();
      }
      
      private function closeSynthPanel() : void
      {
         if(m_synthPanel && m_synthPanel.isPopUp)
         {
            m_synthPanel.hide();
         }
      }
      
      public function openWakeUpHint(param1:int) : void
      {
         if(!m_wakeUpHint)
         {
            m_wakeUpHint = new NewOrbmentWakeUpHint();
         }
         m_wakeUpHint.setTargetId(param1);
         m_wakeUpHint.show();
      }
      
      public function closeWakeUpHint() : void
      {
         if(m_wakeUpHint && m_wakeUpHint.isPopUp)
         {
            m_wakeUpHint.hide();
         }
      }
      
      public function openImprintHint(param1:int) : void
      {
         if(!m_imprintHint)
         {
            m_imprintHint = new NewOrbmentImprintHint();
         }
         m_imprintHint.setTargetId(param1);
         m_imprintHint.show();
      }
      
      public function closeImprintHint() : void
      {
         if(m_imprintHint && m_imprintHint.isPopUp)
         {
            m_imprintHint.hide();
         }
      }
      
      public function getCanAwakeSkillIdById(param1:int) : Boolean
      {
         var _loc4_:Object = null;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         for each(_loc4_ in skillCfgList)
         {
            if(_loc4_ && !(_loc4_ is String))
            {
               _loc2_ = int(_loc4_["SkillID"]);
               _loc3_ = int(_loc4_["CanAwake"]);
               if(param1 == _loc2_ && _loc3_ == 1)
               {
                  return true;
               }
            }
         }
         return false;
      }
      
      public function getAwakeSkillIdById(param1:int) : int
      {
         var _loc4_:Object = null;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         for each(_loc4_ in skillCfgList)
         {
            if(_loc4_ && !(_loc4_ is String))
            {
               _loc2_ = int(_loc4_["SkillID"]);
               _loc3_ = int(_loc4_["CanAwake"]);
               if(param1 == _loc2_ && _loc3_ == 1)
               {
                  return int(_loc4_["AwakeSkillId"]);
               }
            }
         }
         return 0;
      }
      
      public function getAwakeCostById(param1:int) : PropBaseData
      {
         var _loc4_:Object = null;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc5_:Array = null;
         for each(_loc4_ in skillCfgList)
         {
            if(_loc4_ && !(_loc4_ is String))
            {
               _loc2_ = int(_loc4_["SkillID"]);
               _loc3_ = int(_loc4_["CanAwake"]);
               if(param1 == _loc2_ && _loc3_ == 1)
               {
                  _loc5_ = CommonUtils.readRewardArrFromXML(_loc4_["CostList"]);
                  return _loc5_[0];
               }
            }
         }
         return null;
      }
      
      public function getIfAwakeSkillById(param1:int) : Boolean
      {
         var _loc3_:Object = null;
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         for each(_loc3_ in skillCfgList)
         {
            if(_loc3_ && !(_loc3_ is String))
            {
               _loc2_ = int(_loc3_["SkillID"]);
               _loc4_ = int(_loc3_["AwakeSkillId"]);
               if(param1 == _loc2_ && param1 == _loc4_)
               {
                  return true;
               }
            }
         }
         return false;
      }
      
      public function getIfImprintSkill(param1:int) : Boolean
      {
         var _loc4_:Object = null;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         for each(_loc4_ in skillCfgList)
         {
            if(_loc4_ && !(_loc4_ is String))
            {
               _loc2_ = int(_loc4_["SkillID"]);
               _loc3_ = int(_loc4_["CanAwake"]);
               _loc5_ = int(_loc4_["SeniorSkill"]);
               if(param1 == _loc2_ && _loc3_ == 1 && _loc5_ == 1)
               {
                  return true;
               }
            }
         }
         return false;
      }
      
      public function getIfImprintSkillById(param1:int) : Boolean
      {
         var _loc3_:Object = null;
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         for each(_loc3_ in skillCfgList)
         {
            if(_loc3_ && !(_loc3_ is String))
            {
               _loc2_ = int(_loc3_["SkillID"]);
               _loc4_ = int(_loc3_["AwakeSkillId"]);
               _loc5_ = int(_loc3_["SeniorSkill"]);
               if(param1 == _loc2_ && param1 == _loc4_ && _loc5_ == 1)
               {
                  return true;
               }
            }
         }
         return false;
      }
      
      public function getImprintSkillId(param1:int) : Array
      {
         var _loc3_:Object = null;
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:* = null;
         for each(_loc3_ in skillCfgList)
         {
            if(_loc3_ && !(_loc3_ is String))
            {
               _loc2_ = int(_loc3_["SkillID"]);
               _loc4_ = int(_loc3_["SeniorSkill"]);
               if(param1 == _loc2_ && _loc4_ == 1)
               {
                  return ToNumberArray(_loc3_["SkillIds"]);
               }
            }
         }
         return null;
      }
      
      public function getImprintCost(param1:int, param2:int) : PropBaseData
      {
         var _loc4_:Object = null;
         var _loc3_:int = 0;
         var _loc5_:Array = null;
         for each(_loc4_ in skillCfgList)
         {
            if(_loc4_ && !(_loc4_ is String))
            {
               _loc3_ = int(_loc4_["SkillID"]);
               if(param1 == _loc3_)
               {
                  _loc5_ = CommonUtils.readRewardArrFromXML(_loc4_["CostList"]);
                  return _loc5_[param2];
               }
            }
         }
         return 0;
      }
      
      public function updateBackData(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc2_:SkillData = null;
         var _loc3_:Array = this.getImprintSkillId(param1);
         imprintSkillName = "";
         _loc4_ = 0;
         while(_loc4_ < 3)
         {
            _loc2_ = GameData.g_skillAll.getSkill(_loc3_[_loc4_]);
            if(_loc2_)
            {
               if(_loc4_ == 2)
               {
                  imprintSkillName += _loc2_.name;
               }
               else
               {
                  imprintSkillName += _loc2_.name + "、";
               }
            }
            _loc4_++;
         }
      }
      
      public function skillIndexOfImprint(param1:SoulSlotData, param2:int) : int
      {
         var _loc4_:int = 0;
         var _loc3_:Array = param1.ball.awakeSkillIdList;
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            if(_loc3_[_loc4_] == param2)
            {
               return _loc4_;
            }
            _loc4_++;
         }
         return null;
      }
      
      public function notNeedShowImprintBtn(param1:SoulSlotData, param2:int) : Boolean
      {
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc4_:Array = this.getImprintSkillId(param2 + 1);
         var _loc3_:Array = param1.ball.awakeSkillIdList;
         _loc5_ = 0;
         while(_loc5_ < 3)
         {
            _loc6_ = 0;
            while(_loc6_ < _loc3_.length)
            {
               if(_loc3_[_loc6_] == _loc4_[_loc5_] && _loc3_[_loc6_] != param2)
               {
                  return false;
               }
               _loc6_++;
            }
            _loc5_++;
         }
         return true;
      }
      
      public function isHiddenIBButton(param1:int) : Boolean
      {
         var _loc3_:Object = null;
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:Array = null;
         for each(_loc3_ in skillCfgList)
         {
            if(_loc3_ && !(_loc3_ is String))
            {
               _loc2_ = int(_loc3_["SkillID"]);
               _loc4_ = int(_loc3_["AwakeSkillId"]);
               _loc5_ = int(_loc3_["SeniorSkill"]);
               if(param1 == _loc2_ && param1 == _loc4_ && _loc5_ == 1)
               {
                  _loc6_ = ToNumberArray(_loc3_["AttrList"]);
                  return _loc6_[2] == 150;
               }
            }
         }
         return false;
      }
      
      private function ToNumberArray(param1:String, param2:String = ",") : Array
      {
         var _loc5_:int = 0;
         if(param1.length <= 0)
         {
            return [];
         }
         var _loc3_:Array = param1.split(param2);
         var _loc4_:Array = [];
         while(_loc5_ < _loc3_.length)
         {
            _loc4_.push(Number(_loc3_[_loc5_]));
            _loc5_++;
         }
         return _loc4_;
      }
      
      private function initSkillCFG() : void
      {
         skillCfgList = Global.g_ResourcesManager.getResXMLObject("propOrbmentSkill");
      }
      
      public function openSkillHint(param1:int) : void
      {
         if(!m_skillHint)
         {
            m_skillHint = new NewOrbmentSkillHint();
         }
         m_skillHint.setTargetId(param1);
         m_skillHint.show();
      }
      
      private function closeSkillHint() : void
      {
         if(m_skillHint && m_skillHint.isPopUp)
         {
            m_skillHint.hide();
         }
      }
      
      public function changePage(param1:int, param2:int) : void
      {
         var _loc3_:Boolean = false;
         switch(param1 - 10)
         {
            case 0:
               _loc3_ = m_panelData.changeResolvePage(m_panelData.resolveCurrentPage + param2);
               break;
            case 1:
               _loc3_ = m_panelData.changeSkillPage(m_panelData.skillCurrentPage + param2);
               break;
            case 3:
               _loc3_ = m_panelData.changeUpgradePage(m_panelData.upgradeCurrentPage + param2);
               break;
            case 4:
               _loc3_ = m_panelData.changeSynthPage(m_panelData.synthCurrentPage + param2);
         }
         if(_loc3_)
         {
            this.refresh(param1);
         }
      }
      
      public function changeDescription(param1:String) : void
      {
         m_panelData.description = param1;
         refresh(2);
      }
      
      public function chooseItem(param1:int, param2:int) : void
      {
         switch(param1 - 10)
         {
            case 0:
               m_panelData.synthSelected = param2;
               break;
            case 1:
               m_panelData.skillSelected = param2;
               break;
            case 3:
               m_panelData.upgradeSelected = param2;
               break;
            case 4:
               m_panelData.synthSelected = param2;
         }
         this.refresh(param1);
      }
      
      public function get panelData() : NewOrbmentPanelData
      {
         return m_panelData;
      }
      
      public function setCurrentPanel(param1:int) : void
      {
         if(m_panelData.currentShowType == param1)
         {
            return;
         }
         if(OrbmentModule.Is_InGuide)
         {
            return;
         }
         checkGuide(param1);
         this.requestSave();
         m_panelData.currentShowType = param1;
         switch(param1 - 1)
         {
            case 0:
               m_panelData.skillKind = 0;
               this.closeSynthPanel();
               break;
            case 1:
               m_panelData.synthKind = 0;
               this.closeStonePanel();
               this.closeUpgradePanel();
               this.closeSkillHint();
               break;
            case 2:
               m_panelData.synthKind = 0;
               this.closeStonePanel();
               this.closeUpgradePanel();
               this.closeSkillHint();
               this.closeSynthPanel();
         }
         refresh();
      }
      
      public function checkGuide(param1:int) : void
      {
         if(MissionModule.getInstance().checkOpenPanelMission(1003))
         {
            net.protocol.newTask.Send.sendPanelMissionCompleted(1003);
            return;
         }
         switch(OrbmentModule.Orbment_Guide)
         {
            case 0:
               if(param1 == 2)
               {
                  openGuide(2);
               }
               break;
            case 1:
               if(param1 == 1)
               {
                  openGuide(1);
               }
         }
      }
      
      public function refresh(param1:int = 0) : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.refresh(param1);
         }
         if(param1 != 18)
         {
            if(m_stonePanel && m_stonePanel.isPopUp)
            {
               m_stonePanel.refresh();
            }
            else if(m_slotLevelUp && m_slotLevelUp.isPopUp)
            {
               m_slotLevelUp.refresh();
            }
            else if(m_synthPanel && m_synthPanel.isPopUp)
            {
               m_synthPanel.refresh();
            }
         }
      }
      
      public function updateSkillRecommend(param1:int, param2:int, param3:Array, param4:Array) : void
      {
         if(param2 != 2)
         {
            return;
         }
         var _loc5_:SoulSlotData = SoulModel.getInstance().getSoul(m_panelData.slotId);
         if(_loc5_ && _loc5_.itemId == param1 && m_panel.isPopUp)
         {
            m_panel.updateSkillRecommend(param3,param4);
         }
      }
      
      public function changeSlot(param1:int) : void
      {
         var _loc2_:int = 0;
         if(m_panelData.slotId == param1)
         {
            return;
         }
         this.closeStonePanel();
         this.closeUpgradePanel();
         this.requestSave();
         m_panelData.slotId = param1;
         m_panelData.selectedOrbmentSlot = 0;
         m_panelData.tobeChangeSlotId = 0;
         var _loc3_:SoulSlotData = SoulModel.getInstance().getSoul(param1);
         if(_loc3_)
         {
            m_panelData.selectedOrbmentSlot = _loc3_.ball.itemId * 10 + 1;
            m_panelData.tobeChangeSlotId = m_panelData.selectedOrbmentSlot;
            if(!_loc3_.ball.hasGetOrbmentInfo)
            {
               net.protocol.orbment.Send.requestSoulOrbmentInfo(param1);
            }
            else
            {
               if(!_loc3_.ball.hasCalculateLine)
               {
                  OrbmentModule.calculateLine(_loc3_.ball);
               }
               OrbmentModule.getInstance().currentEquipSkill = _loc3_.ball.orbmentSkill;
               m_panelData.can_learn_skill = OrbmentSkillConfig.getInstance().canLearnSkill(_loc3_.ball.lineCountArr);
            }
         }
         if(m_panel.isPopUp && _loc3_)
         {
            _loc2_ = int(_loc3_.ball.superEvolutionType);
            ZhenZhangLiaoSend.requestSkillRecommend(_loc3_.itemId,2,_loc2_);
         }
         refresh();
      }
      
      public function checkShouldSave() : Boolean
      {
         var _loc1_:SoulSlotData = SoulModel.getInstance().getSoul(m_panelData.slotId);
         if(_loc1_ && _loc1_.ball)
         {
            return _loc1_.ball.checkNeedToSave();
         }
         return false;
      }
      
      public function requestSave() : void
      {
         if(!checkShouldSave())
         {
            return;
         }
         var _loc1_:SoulSlotData = SoulModel.getInstance().getSoul(m_panelData.slotId);
         net.protocol.orbment.Send.requestSaveSoulOrbmentItem(_loc1_);
         recoverItemArr();
         _loc1_.ball.recover();
      }
      
      public function requestAwake(param1:int) : void
      {
         var _loc2_:SoulSlotData = SoulModel.getInstance().getSoul(m_panelData.slotId);
         net.protocol.orbment.Send.requstAwakeOrbmentItem(_loc2_,param1);
      }
      
      public function requestBack(param1:int) : void
      {
         var _loc2_:SoulSlotData = SoulModel.getInstance().getSoul(m_panelData.slotId);
         net.protocol.orbment.Send.requstBackOrbmentItem(_loc2_,param1);
      }
      
      public function inlayItem(param1:int) : void
      {
         var _loc3_:SoulSlotData = null;
         var _loc2_:int = OrbmentModule.getInstance().requestSetItemForAll(param1,this.m_panelData.slotId,this.m_panelData.selectedOrbmentSlot % 10);
         if(_loc2_ == 0)
         {
            _loc3_ = SoulModel.getInstance().getSoul(m_panelData.slotId);
            OrbmentModule.getInstance().currentEquipSkill = _loc3_.ball.orbmentSkill;
            m_panelData.can_learn_skill = OrbmentSkillConfig.getInstance().canLearnSkill(_loc3_.ball.lineCountArr);
            this.refresh();
         }
      }
      
      public function recoverItemArr() : void
      {
         if(!m_hasBackUp)
         {
            return;
         }
         m_hasBackUp = false;
      }
      
      public function requestEquipSkill(param1:int) : void
      {
         var _loc2_:SoulSlotData = null;
         if(checkShouldSave())
         {
            _loc2_ = SoulModel.getInstance().getSoul(m_panelData.slotId);
            if(_loc2_)
            {
               _loc2_.ball.orbmentSkill = param1;
            }
            OrbmentModule.getInstance().currentEquipSkill = param1;
            refresh(11);
         }
         else
         {
            net.protocol.orbment.Send.requestSoulOrbmentActiveSkill(m_panelData.slotId,param1);
         }
      }
      
      public function requestSynthById(param1:int) : void
      {
         var _loc2_:int = OrbmentModule.getInstance().checkCanSynth(param1);
         switch(_loc2_)
         {
            case 0:
               net.protocol.orbment.Send.requestUpdateOrbmentSynth(param1);
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("星魂碎片不足");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("铜币不足");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("没有选定要合成的物品");
         }
      }
      
      public function receiveSynthResult(param1:int, param2:int) : void
      {
         var _loc3_:OneOrbmentSynth = null;
         if(m_panel.isPopUp)
         {
            switch(param2)
            {
               case 0:
                  PromptControl.getInstance().autoDestroyText("合成成功");
                  m_panelData.checkUpgradeMaxPage();
                  this.refresh();
                  _loc3_ = OrbmentConfig.getInstance().getOrbmentSynthById(param1);
                  if(OrbmentConfig.getInstance().getSynthDataByTargetId(_loc3_.stone[0].id + 1))
                  {
                     openSynthPanel(_loc3_.stone[0].id + 1);
                  }
                  else
                  {
                     PromptControl.getInstance().autoDestroyText("星魂石已达满级");
                     closeSynthPanel();
                  }
                  break;
               case 1:
                  PromptControl.getInstance().autoDestroyText("星魂背包已满");
                  break;
               case 20:
                  PromptControl.getInstance().autoDestroyText("星魂功能未开启");
                  break;
               default:
                  PromptControl.getInstance().autoDestroyText("合成失败");
            }
         }
      }
      
      public function receiveOrbmentCountChanged() : void
      {
         this.refresh(17);
      }
      
      public function receiveOrbmentSkillChanged(param1:SoulSlotData) : void
      {
         if(param1 && param1.slotId == m_panelData.slotId)
         {
            OrbmentModule.getInstance().currentEquipSkill = param1.ball.orbmentSkill;
            this.refresh(11);
         }
      }
      
      public function receiveSoulOrbmentInfo(param1:SoulSlotData) : void
      {
         if(param1 && param1.slotId == m_panelData.slotId)
         {
            if(!param1.ball.hasCalculateLine)
            {
               OrbmentModule.calculateLine(param1.ball);
               OrbmentModule.getInstance().currentEquipSkill = param1.ball.orbmentSkill;
               m_panelData.can_learn_skill = OrbmentSkillConfig.getInstance().canLearnSkill(param1.ball.lineCountArr);
            }
            this.refresh(1);
         }
      }
      
      public function selectOrbmentSlot(param1:int) : void
      {
         m_panelData.selectedOrbmentSlot = param1;
         m_panelData.tobeChangeSlotId = param1;
         m_panelData.tobeChangeStoneId = 0;
         this.refresh();
      }
      
      public function openStonePanel(param1:Boolean = false) : void
      {
         if(!m_stonePanel)
         {
            m_stonePanel = new NewOrbmentStoneChoosePanel();
         }
         this.isWeaponInlay = param1;
         m_stonePanel.show();
         this.closeUpgradePanel();
      }
      
      public function closeStonePanel() : void
      {
         this.isWeaponInlay = false;
         if(m_stonePanel)
         {
            m_stonePanel.hide();
         }
      }
      
      public function openUpgradePanel() : void
      {
         if(!m_slotLevelUp)
         {
            m_slotLevelUp = new NewOrbmentSlotLevelUp();
         }
         m_slotLevelUp.show();
         this.closeStonePanel();
      }
      
      private function closeUpgradePanel() : void
      {
         if(m_slotLevelUp)
         {
            m_slotLevelUp.hide();
         }
      }
      
      public function setTobeChange(param1:int, param2:int) : void
      {
         this.m_panelData.tobeChangeSlotId = param1;
         this.m_panelData.tobeChangeStoneId = param2;
         this.refresh(18);
      }
      
      public function openSpecialStonePanel() : void
      {
         if(!m_specialStonePanel)
         {
            m_specialStonePanel = new NewOrbmentSpecialStonePanel();
         }
         if(!m_specialStonePanel.isPopUp)
         {
            m_specialStonePanel.show();
         }
      }
      
      public function setResolve(param1:int = 0) : void
      {
         if(m_panel.isPopUp)
         {
            m_panel.setResolveDate(param1);
         }
      }
      
      public function cleanResolve() : void
      {
         if(m_panel.isPopUp)
         {
            m_panel.cleanResolve();
         }
      }
      
      public function openWakeUpStonePanel() : void
      {
         if(!m_wakeUpStonePanel)
         {
            m_wakeUpStonePanel = new NewOrbmentWakeUpStonePanel();
         }
         if(!m_wakeUpStonePanel.isPopUp)
         {
            m_wakeUpStonePanel.show();
         }
      }
   }
}

