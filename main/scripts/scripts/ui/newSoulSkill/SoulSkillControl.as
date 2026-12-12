package ui.newSoulSkill
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.mentalMethod.MentalMethodAttrXmlData;
   import data.propData.PropBaseData;
   import data.skill.SkillData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import data.soul.SoulSlotXmlData;
   import event.LocalEvent;
   import flash.utils.getTimer;
   import func.changesoul.ChangeSoulControl;
   import func.chuochuowo.changeEnhance.ChangeEnhanceControl;
   import func.superEvolution.SuperEvolutionModule;
   import func.zhenZhangLiao.ZhenZhangLiaoSend;
   import module.AbsModule;
   import module.ModuleManager;
   import module.StaticModule;
   import net.protocol.soul.Send;
   import newFunc.deityWeapon.DeityWeaponControl;
   import newFunc.deityWeapon.DeityWeaponSend;
   import ui.activity.PromptMsgCanCallBack;
   import ui.newSoulSkill.Wish.SoulSkillEnhanceWish;
   import ui.newSoulSkill.Wish.SoulSkillEnhanceWishSend;
   import ui.prompt.PromptControl;
   import utils.StringUtil;
   import utils.TextFieldUtil;
   
   public class SoulSkillControl extends AbsModule
   {
      
      private static var m_instance:SoulSkillControl;
      
      private static const ATTR:Array = [["MAX_HP",100,"气血"],["ATK",102,"攻击"],["DEF",103,"防御"],["CRITICAL",104,"暴击"],["PARRY",105,"闪避"],["TEN",106,"坚韧"],["HIT",107,"命中"]];
      
      public static const SkillLimit:Array = [0,0,0,0,10,20,30,40];
      
      public var showDownBtn:Boolean;
      
      public var alert:Boolean = true;
      
      private var m_skillPanel:SoulSkillPanel;
      
      private var m_recommendSoulId:int;
      
      private var m_pvpRecommendList:Array;
      
      private var m_pveRecommendList:Array;
      
      public var m_skillPanelData:SkillPanelData;
      
      private var m_comboSkill:ComboSkillPanel;
      
      public var m_xingYuanAttrSelectIndex:int;
      
      public var m_xingYuanSelectIndex:int;
      
      public var m_ciTiaoNameVec:Array = [];
      
      public var m_selectBox:Array = [0,0,0,0,0,0,0,0];
      
      public var m_ciTiaoSetIndex:int;
      
      private var m_wishPanel:SoulSkillEnhanceWish;
      
      public var m_xingYuanWishList1:Array = [];
      
      public var m_xingYuanWishList2:Array = [];
      
      private var m_dictPanel:SoulSkillEnhanceDict;
      
      public var m_lotterySoulSlotId:int = 0;
      
      public var m_lotteryEnhanceSlotId:int = 0;
      
      public var flipCard:int = 1;
      
      public var m_qualityType:int;
      
      public var m_cardIdList:Array = [];
      
      public var m_lotterySoulItemUid:String = "";
      
      public var qualityCfgList:Object;
      
      public var ciTiaoCfgList:Object;
      
      public var ciTiaoCfgList1:Array;
      
      public var currentData:Array = [];
      
      public var currentDesc:String = "";
      
      public var _fromPanel:int = 0;
      
      public var _banEnhancePanel:Boolean = false;
      
      private var _firstOpen:Boolean = true;
      
      private var m_lastSendTime:int;
      
      public function SoulSkillControl()
      {
         super();
         if(m_instance)
         {
            throw Error("SoulSkillControl是单例");
         }
         m_skillPanelData = new SkillPanelData();
         m_skillPanel = new SoulSkillPanel();
         m_dictPanel = new SoulSkillEnhanceDict();
         Global.g_LocalEvents.addEventListener("Soul_Skill_Change",onSkillChange);
         Global.g_LocalEvents.addEventListener("NOW_EXP_CHANGED",onExpChange);
      }
      
      public static function getInstance() : SoulSkillControl
      {
         if(!m_instance)
         {
            m_instance = new SoulSkillControl();
            ModuleManager.getInstance().pushModule(StaticModule.name_SkillLearn,m_instance);
         }
         return m_instance;
      }
      
      private function onSkillChange(param1:LocalEvent) : void
      {
         this.refresh();
      }
      
      private function onExpChange(param1:LocalEvent) : void
      {
         this.refresh();
      }
      
      public function refresh() : void
      {
         if(this.m_skillPanelData.isOpen)
         {
            this.m_skillPanel.show();
            this.m_skillPanel.refresh();
         }
         else
         {
            this.m_skillPanel.hide();
         }
      }
      
      public function updateSkillRecommend(param1:int, param2:int, param3:Array, param4:Array) : void
      {
         if(param2 != 1)
         {
            return;
         }
         var _loc5_:SoulSlotData = getCurrentSoul();
         if(_loc5_ && _loc5_.itemId == param1)
         {
            m_recommendSoulId = param1;
            m_pvpRecommendList = param3;
            m_pveRecommendList = param4;
            m_skillPanel.updateSkillRecommend(param3,param4);
         }
      }
      
      public function refreshSkillRecommend() : void
      {
         var _loc1_:SoulSlotData = getCurrentSoul();
         if(_loc1_ && _loc1_.itemId == m_recommendSoulId)
         {
            m_skillPanel.updateSkillRecommend(m_pvpRecommendList,m_pveRecommendList);
         }
      }
      
      public function setXingYuanSelectIndex(param1:int) : void
      {
         m_xingYuanSelectIndex = param1;
         m_wishPanel.update();
      }
      
      public function openWishPanel(param1:int) : void
      {
         if(!m_wishPanel)
         {
            m_wishPanel = new SoulSkillEnhanceWish();
         }
         m_wishPanel.setData(param1);
         if(!m_wishPanel.isPopUp)
         {
            m_wishPanel.show();
         }
         m_wishPanel.update();
      }
      
      public function closeWishPanel() : void
      {
         if(m_wishPanel)
         {
            m_wishPanel.hide();
         }
      }
      
      public function openDictPanel() : void
      {
         if(!m_dictPanel)
         {
            m_dictPanel = new SoulSkillEnhanceDict();
         }
         if(!m_dictPanel.isPopUp)
         {
            m_dictPanel.show();
         }
      }
      
      public function startAnimation() : void
      {
         if(m_skillPanel)
         {
            m_skillPanel.startAnimation();
         }
      }
      
      public function initQualityCFG() : void
      {
         qualityCfgList = Global.g_ResourcesManager.getResXMLObject("propSkillSlotEnhanceQuality");
      }
      
      public function getCostInfoByQualityId(param1:int, param2:int) : Array
      {
         var _loc3_:Object = null;
         var _loc4_:int = 0;
         var _loc5_:Array = [];
         for each(_loc3_ in qualityCfgList)
         {
            if(_loc3_ && !(_loc3_ is String))
            {
               _loc4_ = int(_loc3_["Quality"]);
               if(_loc4_ == param1)
               {
                  if(param1 != 3 && param1 != 4)
                  {
                     return ToNumberArray(_loc3_["Cost"]);
                  }
                  if(param2)
                  {
                     return ToNumberArray(_loc3_["SeniorCost"]);
                  }
                  return ToNumberArray(_loc3_["Cost"]);
               }
            }
         }
         return _loc5_;
      }
      
      public function getAllAtterDesc(param1:*, param2:int) : String
      {
         var _loc3_:Object = null;
         var _loc7_:int = 0;
         var _loc4_:int = 0;
         var _loc6_:int = 0;
         var _loc5_:String = null;
         var _loc8_:String = "";
         var _loc9_:Array = getAttrByCiTiaoId(param1);
         for each(_loc3_ in qualityCfgList)
         {
            if(_loc3_ && !(_loc3_ is String))
            {
               _loc7_ = int(_loc3_["Quality"]);
               if(_loc7_ == param2)
               {
                  _loc4_ = 0;
                  while(_loc4_ < 7)
                  {
                     _loc6_ = 0;
                     while(_loc6_ < _loc9_.length)
                     {
                        if(_loc9_[_loc6_][0] == ATTR[_loc4_][0])
                        {
                           _loc5_ = ATTR[_loc4_][0];
                           _loc8_ = _loc8_ + ATTR[_loc4_][2] + ":+" + _loc3_[_loc5_] + "\n";
                        }
                        _loc6_++;
                     }
                     _loc4_++;
                  }
                  return _loc8_;
               }
            }
         }
         return _loc8_;
      }
      
      public function getAtterDesc(param1:int, param2:*) : String
      {
         var _loc3_:Object = null;
         var _loc7_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:String = null;
         var _loc8_:String = "";
         var _loc6_:MentalMethodAttrXmlData = SoulModel.getInstance().getMentalMethodAttr().getValue(param2);
         for each(_loc3_ in qualityCfgList)
         {
            if(_loc3_ && !(_loc3_ is String))
            {
               _loc7_ = int(_loc3_["Quality"]);
               if(_loc7_ == param1)
               {
                  _loc4_ = 0;
                  while(_loc4_ < 7)
                  {
                     if(ATTR[_loc4_][1] == param2)
                     {
                        _loc5_ = ATTR[_loc4_][0];
                        return _loc6_.name + ":+" + _loc3_[_loc5_];
                     }
                     _loc4_++;
                  }
               }
            }
         }
         return _loc8_;
      }
      
      public function getAttrNumberAdd(param1:int, param2:int) : Array
      {
         var _loc3_:Object = null;
         var _loc6_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:String = null;
         var _loc7_:Array = [];
         for each(_loc3_ in qualityCfgList)
         {
            if(_loc3_ && !(_loc3_ is String))
            {
               _loc6_ = int(_loc3_["Quality"]);
               if(_loc6_ == param1)
               {
                  _loc4_ = 0;
                  while(_loc4_ < 7)
                  {
                     if(ATTR[_loc4_][1] == param2)
                     {
                        _loc5_ = ATTR[_loc4_][0];
                        return [param2,Number(_loc3_[_loc5_])];
                     }
                     _loc4_++;
                  }
               }
            }
         }
         return null;
      }
      
      public function getNextNums(param1:int, param2:int) : int
      {
         var _loc3_:int = 0;
         var _loc4_:Object = null;
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         for each(_loc4_ in qualityCfgList)
         {
            if(_loc4_ && !(_loc4_ is String))
            {
               _loc6_ = int(_loc4_["Quality"]);
               _loc5_ = int(_loc4_["Protect"]);
               if(_loc6_ == param1)
               {
                  if(param1 >= 7)
                  {
                     _loc3_ = _loc5_;
                  }
                  else
                  {
                     _loc3_ = _loc5_ - param2;
                  }
                  return _loc3_;
               }
            }
         }
         return _loc3_;
      }
      
      public function initCiTiaoCFG() : void
      {
         ciTiaoCfgList = Global.g_ResourcesManager.getResXMLObject("propSkillSlotEnhance");
         ciTiaoCfgList1 = [];
         for each(var _loc1_:Object in ciTiaoCfgList)
         {
            if(_loc1_ && !(_loc1_ is String))
            {
               ciTiaoCfgList1.push(_loc1_);
            }
         }
      }
      
      public function getCiTiaoById(param1:int) : String
      {
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         var _loc4_:String = "";
         for each(_loc2_ in ciTiaoCfgList)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_["Id"]);
               if(_loc3_ == param1)
               {
                  return _loc2_["Name"];
               }
            }
         }
         return _loc4_;
      }
      
      public function getBuffDescByBuffId(param1:*) : String
      {
         var _loc3_:String = "品质达无暇及以上才激活词条效果";
         var _loc2_:Object = null;
         var _loc4_:Object = null;
         _loc2_ = Global.g_ResourcesManager.getResXMLObject("propBuff");
         _loc4_ = _loc2_[param1];
         if(_loc4_)
         {
            _loc3_ = _loc4_.Desc;
            return TextFieldUtil.getHtmlFont(_loc3_,"FFFF00");
         }
         return TextFieldUtil.getHtmlFont(_loc3_,"FF0000");
      }
      
      public function getAttrByCiTiaoId(param1:int) : Array
      {
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         var _loc4_:* = null;
         if(param1 == 0)
         {
            param1 = 1;
         }
         for each(_loc2_ in ciTiaoCfgList)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_["Id"]);
               if(_loc3_ == param1)
               {
                  return readAttrTypeFromXML(_loc2_["RandomAttr"]);
               }
            }
         }
         return null;
      }
      
      public function getBuffIdList(param1:int) : Array
      {
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         var _loc4_:Array = [];
         for each(_loc2_ in ciTiaoCfgList)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_["Id"]);
               if(_loc3_ == param1)
               {
                  return ToNumberArray(_loc2_["BuffList"]);
               }
            }
         }
         return _loc4_;
      }
      
      public function getKeySolt(param1:*) : Array
      {
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         var _loc4_:Array = [];
         for each(_loc2_ in ciTiaoCfgList)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_["Id"]);
               if(_loc3_ == param1)
               {
                  return ToNumberArray(_loc2_["KeySlot"]);
               }
            }
         }
         return _loc4_;
      }
      
      public function getCiTiaoRatioDescByType(param1:int) : Array
      {
         var _loc4_:int = 0;
         var _loc5_:Array = null;
         var _loc2_:Array = this.ciTiaoCfgList1;
         var _loc6_:Array = [];
         var _loc3_:Array = [];
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc5_ = this.getKeySolt(_loc4_ + 1);
            if(_loc5_[0] == param1)
            {
               if(param1 == 1)
               {
                  _loc6_.push(ciTiaoCfgList[_loc4_ + 1]);
               }
               else
               {
                  _loc3_.push(ciTiaoCfgList[_loc4_ + 1]);
               }
            }
            _loc4_++;
         }
         if(param1 == 1)
         {
            return _loc6_;
         }
         return _loc3_;
      }
      
      override public function openPanel() : void
      {
         var _loc1_:int = 0;
         super.openPanel();
         if(!this.m_skillPanelData.isOpen)
         {
            this.m_skillPanelData.isOpen = true;
            this.m_skillPanelData.slot = GameData.me.slotID;
         }
         if(_firstOpen)
         {
            this.initQualityCFG();
            this.initCiTiaoCFG();
         }
         _firstOpen = false;
         this.flipCard = 0;
         var _loc2_:SoulSlotData = getCurrentSoul();
         if(_loc2_)
         {
            _loc1_ = int(_loc2_.ball.superEvolutionType);
            ZhenZhangLiaoSend.requestSkillRecommend(_loc2_.itemId,1,_loc1_);
         }
         SoulSkillEnhanceWishSend.requestAllData();
         this.refresh();
      }
      
      public function get isPanelOpen() : Boolean
      {
         if(this.m_skillPanel)
         {
            return this.m_skillPanel.isPopUp;
         }
         return false;
      }
      
      public function switchTab(param1:int) : void
      {
         _fromPanel = param1;
      }
      
      public function isBanEnhancePanel(param1:Boolean) : void
      {
         _banEnhancePanel = param1;
      }
      
      override public function closePanel() : void
      {
         super.closePanel();
         ChangeSoulControl.getInstance().isQuicklyClose = false;
         this.m_skillPanelData.isOpen = false;
         this._banEnhancePanel = false;
         this.refresh();
      }
      
      public function openActiveComboSkill() : void
      {
         if(!m_comboSkill)
         {
            m_comboSkill = new ComboSkillPanel();
         }
         m_comboSkill.show();
      }
      
      public function closeActiveComboSkill() : void
      {
         if(m_comboSkill && m_comboSkill.isPopUp)
         {
            m_comboSkill.hide();
         }
         if(this.m_skillPanel && this.m_skillPanel.isPopUp)
         {
            this.m_skillPanel.updateComboSkill();
         }
      }
      
      public function changeSlot(param1:int) : void
      {
         this.m_skillPanelData.slot = param1;
         this.flipCard = 0;
         this.refresh();
         ChangeEnhanceControl.getInstance().update();
      }
      
      public function changeEnhanceSkillSlot(param1:int) : void
      {
         this.m_skillPanelData.enhanceSkillSlot = param1;
         this.flipCard = 0;
         this.refresh();
         ChangeEnhanceControl.getInstance().update();
      }
      
      public function levelUP(param1:int) : void
      {
      }
      
      public function startChangeSkill(param1:int) : void
      {
         this.m_skillPanelData.hasMask = true;
         this.m_skillPanelData.changeId = param1;
         this.refresh();
      }
      
      public function cancelChangeSkill() : void
      {
         this.m_skillPanelData.hasMask = false;
         this.refresh();
      }
      
      public function changeSkill(param1:int, param2:int) : void
      {
         this.requestChangeSkill(param1,param2 - 2);
         this.refresh();
      }
      
      public function clickChange(param1:int, param2:int = 0) : void
      {
         if(param1 == 16)
         {
            DeityWeaponSend.sendGetPassiveList(SoulSkillControl.getInstance().getCurrentSoul().slotId);
            DeityWeaponControl.getInstance().openSelectSkillPanel();
         }
         else
         {
            this.requestChangeSkill(param1,this.m_skillPanelData.changeId,param2);
            this.refresh();
         }
      }
      
      private function requestChangeSkill(param1:int, param2:int, param3:int = 0) : void
      {
         var _loc7_:SoulSlotData = null;
         var _loc6_:SkillData = null;
         var _loc4_:int = 0;
         var _loc5_:Array = null;
         var _loc8_:int = 0;
         _loc7_ = null;
         _loc6_ = null;
         _loc4_ = 0;
         _loc5_ = null;
         _loc8_ = 0;
         if(param1 == 100)
         {
            _loc7_ = SoulModel.getInstance().getSoul(this.m_skillPanelData.slot);
            _loc6_ = GameData.g_skillAll.getSkill(param3);
            if(_loc6_ && _loc7_)
            {
               _loc4_ = int(_loc6_.id);
               _loc5_ = _loc7_.ball.soulBallSkillArr;
               while(_loc8_ < _loc5_.length)
               {
                  if(_loc5_[_loc8_] == _loc4_)
                  {
                     SoulModel.getInstance().updateSkill(_loc7_.slotId,_loc8_ + 1,0);
                  }
                  _loc8_++;
               }
            }
            Send.sendSkillQuick(this.m_skillPanelData.slot,param1,param2,param3);
            this.m_skillPanelData.hasMask = false;
            return;
         }
         _loc7_ = SoulModel.getInstance().getSoul(this.m_skillPanelData.slot);
         _loc6_ = this.m_skillPanelData.getSkillByIndex(param1);
         if(_loc6_ && _loc7_)
         {
            _loc4_ = int(_loc6_.id);
            _loc5_ = _loc7_.ball.soulBallSkillArr;
            while(_loc8_ < _loc5_.length)
            {
               if(_loc5_[_loc8_] == _loc4_)
               {
                  SoulModel.getInstance().updateSkill(_loc7_.slotId,_loc8_ + 1,0);
               }
               _loc8_++;
            }
         }
         Send.sendSkillQuick(this.m_skillPanelData.slot,param1 + 8,param2);
         this.m_skillPanelData.hasMask = false;
      }
      
      public function checkSkillLevelLimit(param1:int) : Boolean
      {
         var _loc2_:SkillData = this.m_skillPanelData.getSkillByIndex(param1);
         if(_loc2_.level < 1)
         {
            if(m_skillPanelData.getSoulSlotData() && m_skillPanelData.getSoulSlotData().ball && m_skillPanelData.getSoulSlotData().ball.soulBallLv < SkillLimit[param1])
            {
               return true;
            }
         }
         return false;
      }
      
      public function skillLevelDown(param1:int) : void
      {
         var _loc2_:SkillData = this.m_skillPanelData.getSkillByIndex(param1);
         if(_loc2_.level <= 1)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("技能大于1级才能降级");
            return;
         }
         if(param1 >= 1 && param1 <= 2)
         {
            Send.sendSoulLevelDownSkill(this.m_skillPanelData.slot,param1);
         }
         else if(param1 >= 3 && param1 <= 8)
         {
            Send.sendSoulLevelDownSkill(this.m_skillPanelData.slot,param1 + 5);
         }
      }
      
      public function skillLevelUp(param1:int, param2:int) : void
      {
         var _loc5_:PromptMsgCanCallBack = null;
         var _loc6_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:SkillData = this.m_skillPanelData.getSkillByIndex(param1);
         if(checkSkillLevelLimit(param1))
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("武魂等级达到" + SkillLimit[param1] + "才可以学习此技能");
            return;
         }
         var _loc7_:SkillData = GameData.g_skillAll.getSkill(_loc4_.id + 1);
         if(_loc7_ && _loc7_.level > param2)
         {
            _loc7_ = null;
         }
         if(!_loc7_)
         {
            return;
         }
         _loc6_ = int(_loc7_.learnItem.needExp[1]);
         _loc3_ = int(_loc7_.learnItem.needExp[0]);
         if(_loc3_ == 0 && _loc6_ > GameData.me.nowExp)
         {
            if(staticCFG.count_EnergyBuy <= 0)
            {
               _loc5_ = new PromptMsgCanCallBack("能量用尽，请到战魂殿或远航赚取能量。","提示信息");
               _loc5_.yesLabel = "我知道了";
               StaticModule.promptControl.autoDestroyText("能量用尽，请到战魂殿或远航赚取能量。");
               return;
            }
            _loc5_ = new PromptMsgCanCallBack("您的能量不足，是否要购买能量晶？","提示信息",2,StaticModule.energyUseModule.openPanel);
            PromptWindowControl.getInstance().prompt(_loc5_);
            return;
         }
         if(param1 >= 1 && param1 <= 2)
         {
            this.sendSoulLevelUpSkill(this.m_skillPanelData.slot,param1);
         }
         else if(param1 >= 3 && param1 <= 8)
         {
            this.sendSoulLevelUpSkill(this.m_skillPanelData.slot,param1 + 5);
         }
         else if(param1 >= 9 && param1 <= 16)
         {
            this.sendSoulLevelUpSkill(this.m_skillPanelData.slot,param1 + 5);
         }
      }
      
      public function sendSoulLevelUpSkill(param1:int, param2:int, param3:int = 0) : void
      {
         var _loc4_:int = getTimer();
         if(_loc4_ - 200 > m_lastSendTime)
         {
            m_lastSendTime = _loc4_;
            Send.sendSoulLevelUpSkill(param1,param2,param3);
         }
      }
      
      public function skillEvolution() : void
      {
         SuperEvolutionModule.getInstance().checkAndOpenPanel(this.m_skillPanelData.slot);
      }
      
      public function get panelData() : SkillPanelData
      {
         return this.m_skillPanelData;
      }
      
      public function getCurrentSoul() : SoulSlotData
      {
         var _loc1_:* = null;
         return SoulModel.getInstance().getSoul(this.m_skillPanelData.slot);
      }
      
      public function checkShowHSkill(param1:SoulSlotData) : Boolean
      {
         var _loc2_:SoulSlotXmlData = null;
         if(param1)
         {
            _loc2_ = GameData.g_soulKeyBox.getValue(param1.itemId);
            if(_loc2_)
            {
               if(_loc2_.soulType == 16)
               {
                  return param1.ball.quality == 4;
               }
               return (_loc2_.isGhost > 0 || _loc2_.spSkillId > 0) && param1.ball.quality == 4;
            }
         }
         return false;
      }
      
      public function checkSoulIsGhost(param1:SoulSlotData) : Boolean
      {
         var _loc2_:SoulSlotXmlData = GameData.g_soulKeyBox.getValue(param1.itemId);
         if(_loc2_)
         {
            return _loc2_.isGhost > 0;
         }
         return false;
      }
      
      public function checkActiveHSkill(param1:PropBaseData) : Boolean
      {
         var _loc2_:SoulSlotXmlData = null;
         if(param1 && param1.soulBallActiveSkill)
         {
            _loc2_ = GameData.g_soulKeyBox.getValue(param1.itemId);
            if(_loc2_ && _loc2_.hKeySkillId > 0 && _loc2_.soulType != 16)
            {
               return param1.soulBallSkillArr[5] == int(_loc2_.hKeySkillId);
            }
         }
         return false;
      }
      
      public function checkActiveSpSkill(param1:PropBaseData) : Boolean
      {
         var _loc2_:SoulSlotXmlData = null;
         if(param1 && param1.soulBallActiveSkill)
         {
            _loc2_ = GameData.g_soulKeyBox.getValue(param1.itemId);
            if(_loc2_ && _loc2_.spSkillId > 0)
            {
               return param1.soulBallSkillArr[5] > 0;
            }
         }
         return false;
      }
      
      public function checkLevelSpSkill(param1:PropBaseData) : Boolean
      {
         var _loc3_:SoulSlotXmlData = null;
         var _loc2_:int = 0;
         if(param1 && param1.soulBallActiveSkill)
         {
            _loc3_ = GameData.g_soulKeyBox.getValue(param1.itemId);
            if(_loc3_ && _loc3_.spSkillId > 0)
            {
               _loc2_ = int(param1.soulBallSkillArr[5]);
               if(_loc2_ > 0)
               {
                  if(GameData.g_skillAll.getSkill(_loc2_ + 1))
                  {
                     return true;
                  }
               }
            }
         }
         return false;
      }
      
      public function checkActivePeerlessSkill(param1:PropBaseData) : Boolean
      {
         var _loc2_:SoulSlotXmlData = null;
         if(param1 && param1.soulBallActiveSkill)
         {
            _loc2_ = GameData.g_soulKeyBox.getValue(param1.itemId);
            if(_loc2_ && _loc2_.soulType == 16)
            {
               return param1.soulBallSkillArr[5] > 0;
            }
         }
         return false;
      }
      
      public function checkPeerlessBall(param1:PropBaseData) : Boolean
      {
         var _loc2_:SoulSlotXmlData = null;
         if(param1)
         {
            _loc2_ = GameData.g_soulKeyBox.getValue(param1.itemId);
            if(_loc2_ && _loc2_.soulType == 16)
            {
               return true;
            }
         }
         return false;
      }
      
      public function onShowSixSkill() : void
      {
         if(m_skillPanel != null)
         {
            m_skillPanel.onShowSixSkill();
         }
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
      
      public function readAttrTypeFromXML(param1:String) : Array
      {
         var _loc6_:Array = null;
         var _loc2_:Array = [];
         var _loc3_:Array = [];
         var _loc4_:Array = StringUtil.extractStringToArray(param1,";");
         for each(var _loc5_:String in _loc4_)
         {
            _loc6_ = StringUtil.extractStringToStringArrayArr(_loc5_);
            if(!_loc3_[_loc6_[0]])
            {
               _loc3_[_loc6_[0]] = true;
               _loc2_.push(_loc6_[0]);
            }
         }
         return _loc2_;
      }
   }
}

