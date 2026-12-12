package ui.newSoulSkill
{
   import cfg.Global;
   import control.data.DataBackpackControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.soul.SoulSlotData;
   import data.soulAttrCalculater.SoulAttrCalculater;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.utils.setTimeout;
   import ui.backpack.BackpackControl;
   import ui.newSoulSkill.Wish.SoulSkillEnhanceWishSet;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   import utils.ColorTool;
   
   public class SoulSkillEnhancePanel
   {
      
      public static const MAX_HP:int = 100;
      
      public static const ATK:int = 102;
      
      public static const DEF:int = 103;
      
      public static const CRITICAL:int = 104;
      
      public static const PARRY:int = 105;
      
      public static const TEN:int = 106;
      
      public static const HIT:int = 107;
      
      private static const ITEM_NUM:int = 3;
      
      private static const ATTR:Array = [["MAX_HP",100,"气血",1],["ATK",102,"攻击",2],["DEF",103,"防御",3],["CRITICAL",104,"暴击",4],["PARRY",105,"闪避",5],["TEN",106,"坚韧",6],["HIT",107,"命中",7]];
      
      private var m_mainView:MovieClip;
      
      private var m_btnTip:F_itemTip;
      
      private var m_btnDict:F_button;
      
      private var m_textZhanLi:F_label;
      
      private var m_textJiaCheng:F_label;
      
      private var m_textAttr:Vector.<F_label>;
      
      private var m_textAttrName:Vector.<F_label>;
      
      private var m_mcAttrIcon:Vector.<MovieClip>;
      
      private var m_textDesc:F_label;
      
      private var m_currentSlot:MovieClip;
      
      private var m_currentSkillStar:MovieClip;
      
      private var m_currentSkillEff:MovieClip;
      
      private var m_currentSkillSlot:MovieClip;
      
      private var m_currentSkillIcon:MovieClip;
      
      private var m_currentIcon:EnhanceDictIcon;
      
      private var m_enhanceSlotVec:Vector.<SoulSkillEnhanceSlotItem>;
      
      private var m_cardList:Vector.<SoulSkillEnhanceCardItem>;
      
      private var m_cardIdList:Array;
      
      private var selectType:int;
      
      private var m_grid0:F_absGrid;
      
      private var m_grid1:F_absGrid;
      
      private var m_btnRequest1:SimpleButton;
      
      private var m_btnRequest5:SimpleButton;
      
      private var m_textMaterial0:F_label;
      
      private var m_textMaterial1:F_label;
      
      private var m_costId:int;
      
      private var m_costNum:int;
      
      private var m_haveCostNum:int;
      
      private var m_selectBoxIndex:int;
      
      private var m_mcCheckBox:MovieClip;
      
      private var m_checkboxGroup:MovieClip;
      
      private var m_normal:MovieClip;
      
      private var m_select:MovieClip;
      
      private var m_mcWish:SoulSkillEnhanceWishSet;
      
      private var m_slotData:SoulSlotData;
      
      private var m_skillData:SkillPanelData;
      
      private var m_currentInfoArr:Array = [];
      
      private var m_allInfoArr:Array = [];
      
      private var m_qualityType:int;
      
      private var m_showProtect:int = 0;
      
      private var lastAttr:int;
      
      public function SoulSkillEnhancePanel(param1:MovieClip)
      {
         super();
         m_mainView = param1;
         initUI();
      }
      
      private static function prompt(param1:String) : void
      {
         PromptControl.getInstance().autoDestroyText(param1);
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_mainView.visible = param1;
      }
      
      private function initUI() : void
      {
         var _loc1_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         m_enhanceSlotVec = new Vector.<SoulSkillEnhanceSlotItem>();
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            m_enhanceSlotVec.push(new SoulSkillEnhanceSlotItem(m_mainView["fla_mcSkillEnhaceSlot" + _loc1_],_loc1_ + 1));
            _loc1_++;
         }
         m_cardList = new Vector.<SoulSkillEnhanceCardItem>();
         _loc3_ = 1;
         while(_loc3_ < 6)
         {
            m_cardList.push(new SoulSkillEnhanceCardItem(m_mainView["fla_mcCardSelect" + _loc3_] as MovieClip,_loc3_));
            _loc3_++;
         }
         m_mcWish = new SoulSkillEnhanceWishSet(m_mainView["fla_mcWish"] as MovieClip,1);
         m_currentSlot = m_mainView["fla_mcCurrentSlot"];
         m_currentSkillStar = m_currentSlot["fla_currentSkillStar"];
         m_currentSkillStar.gotoAndStop(1);
         m_currentSkillStar.visible = false;
         m_currentSkillEff = m_currentSlot["fla_currentSkillEffect"];
         m_currentSkillEff.gotoAndStop(1);
         m_currentSkillSlot = m_currentSlot["fla_currentSkillSlot"];
         m_currentSkillSlot.gotoAndStop(1);
         m_currentIcon = new EnhanceDictIcon();
         m_currentSkillIcon = m_currentSlot["fla_currentSkillCiTiao"];
         m_currentSkillIcon.x = 355;
         m_currentSkillIcon.y = 215;
         m_currentSkillIcon.addChild(m_currentIcon);
         m_grid0 = new F_absGrid(0,m_mainView["fla_grid0"]);
         m_grid1 = new F_absGrid(0,m_mainView["fla_grid1"]);
         m_textMaterial0 = new F_label(m_mainView["fla_txtMaterial0"] as TextField);
         m_textMaterial1 = new F_label(m_mainView["fla_txtMaterial1"] as TextField);
         m_btnRequest1 = m_mainView["fla_btnRequest1"];
         m_btnRequest5 = m_mainView["fla_btnRequest5"];
         m_btnRequest1.addEventListener("click",onGoClickHandler1);
         m_btnRequest5.addEventListener("click",onGoClickHandler5);
         m_btnDict = new F_button(m_mainView["fla_btnDict"]);
         m_btnDict.addEventListener("click",onOpenDict);
         m_textZhanLi = new F_label(m_mainView["fla_txtZhanLi"] as TextField);
         m_textZhanLi.text = "0";
         m_textJiaCheng = new F_label(m_mainView["fla_txtJiaCheng"] as TextField);
         m_textJiaCheng.text = "0";
         m_textAttr = new Vector.<F_label>();
         m_textAttrName = new Vector.<F_label>();
         m_mcAttrIcon = new Vector.<MovieClip>();
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            m_textAttr.push(new F_label(m_mainView["fla_txtAttr" + _loc2_]));
            m_textAttr[_loc2_].visible = false;
            m_textAttrName.push(new F_label(m_mainView["fla_txtAttrName" + _loc2_]));
            m_textAttrName[_loc2_].visible = false;
            m_mcAttrIcon.push(m_mainView["fla_mcAttrIcon" + _loc2_]);
            m_mcAttrIcon[_loc2_].visible = false;
            m_mcAttrIcon[_loc2_].gotoAndStop(1);
            _loc2_++;
         }
         m_textDesc = new F_label(m_mainView["fla_txtDescribe"] as TextField);
         m_textDesc.text = "";
         m_btnTip = new F_itemTip(m_mainView["fla_btnTip"]);
         m_btnTip.tipWidth = 320;
         m_checkboxGroup = m_mainView["fla_checkBox"] as MovieClip;
         m_checkboxGroup.addEventListener("click",onSelect);
         m_checkboxGroup.visible = false;
         m_normal = m_checkboxGroup["normal"];
         m_select = m_checkboxGroup["select"];
         m_selectBoxIndex = 0;
         m_mcCheckBox = m_mainView["fla_mcCheckBox"] as MovieClip;
         m_mcCheckBox.visible = false;
         Global.g_LocalEvents.addEventListener("updatePackNum",onItemChange);
      }
      
      public function update() : void
      {
         var _loc3_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         m_skillData = SoulSkillControl.getInstance().m_skillPanelData;
         m_slotData = SoulSkillControl.getInstance().getCurrentSoul();
         m_allInfoArr = m_slotData.ball.soulSkillEnhanceInfoList;
         m_currentInfoArr = m_slotData.ball.soulSkillEnhanceCurInfoList;
         m_cardIdList = SoulSkillControl.getInstance().m_cardIdList;
         m_qualityType = m_allInfoArr[m_skillData.enhanceSkillSlot - 1][1];
         m_selectBoxIndex = m_allInfoArr[m_skillData.enhanceSkillSlot - 1][4];
         var _loc2_:Array = SoulSkillControl.getInstance().getCostInfoByQualityId(m_qualityType,m_selectBoxIndex);
         m_costId = _loc2_[0];
         m_costNum = _loc2_[1];
         m_currentSkillSlot.gotoAndStop(m_skillData.enhanceSkillSlot);
         if(m_qualityType > 2 && m_qualityType < 5)
         {
            m_checkboxGroup.visible = true;
            m_mcCheckBox.visible = true;
            m_normal.visible = m_selectBoxIndex == 0;
            m_select.visible = m_selectBoxIndex == 1;
         }
         else
         {
            m_checkboxGroup.visible = false;
            m_mcCheckBox.visible = false;
            m_normal.visible = false;
            m_select.visible = false;
         }
         m_currentSkillStar.visible = m_qualityType >= 5;
         m_currentSkillStar.gotoAndStop(m_qualityType - 4);
         this.onItemChange(null);
         var _loc4_:PropBaseData = GameData.g_propList.getProp(m_costId);
         m_grid0.addOrUpdateIcon(_loc4_);
         var _loc1_:PropBaseData = GameData.g_propList.getProp(m_costId);
         m_grid1.addOrUpdateIcon(_loc1_);
         _loc3_ = 0;
         while(_loc3_ < 3)
         {
            m_enhanceSlotVec[_loc3_].setData(m_skillData.enhanceSkillSlot);
            m_enhanceSlotVec[_loc3_].update(m_allInfoArr[_loc3_]);
            _loc3_++;
         }
         m_mcWish.setData(m_skillData.enhanceSkillSlot,m_qualityType > 6);
         m_currentIcon.Slot = m_skillData.enhanceSkillSlot;
         m_currentIcon.setCurrentData(m_allInfoArr[m_skillData.enhanceSkillSlot - 1],4);
         m_currentIcon.update(m_allInfoArr[m_skillData.enhanceSkillSlot - 1],4);
         SoulSkillControl.getInstance().currentData = m_allInfoArr[m_skillData.enhanceSkillSlot - 1];
         if(m_allInfoArr[m_skillData.enhanceSkillSlot - 1][1] <= 1)
         {
            m_currentSkillEff.gotoAndStop(1);
         }
         else
         {
            m_currentSkillEff.gotoAndStop(m_allInfoArr[m_skillData.enhanceSkillSlot - 1][1]);
         }
         SoulSkillControl.getInstance().m_qualityType = m_qualityType;
         this.updateZhanliData();
         this.updateCardInfo();
         m_btnTip.tipContent = "<font color=\'#00FF00\'>说明：</font>\n<font color=\'#FFFF00\'>1、</font>U、I、O技能键位可佩戴破军/抵御类词条\n<font color=\'#FFFF00\'>2、</font>词条品质分为普通、精琢、无暇、绝伦、完美1星、完美2星、完美3星\n<font color=\'#FFFF00\'>3、</font>可使用初级灵炼丹、中级灵炼丹、高级灵炼丹进行词条灵炼\n<font color=\'#FFFF00\'>4、</font>每种品质词条只有随机一种属性，无暇及以上品质词条有额外的技能效果\n<font color=\'#FFFF00\'>5、</font>无暇和绝伦品质词条可以进行精英灵炼，但是灵炼保底次数不会增加\n<font color=\'#FFFF00\'>6、</font>完美三星灵炼时，每条词条20至25次内必出，必出完美三星品质\n<font color=\'#FFFF00\'>7、</font>品质达到完美三星后，可设置心愿灵炼(自选词条+属性)，35次内必出心愿，提前或保底出都会重置心愿和次数\n<font color=\'#FFFF00\'>8、</font>词条概率：\n<font color=\'#00FF00\'>破军:</font>\n" + this.RatioDesc(1) + "<font color=\'#00FF00\'>抵御:</font>\n" + this.RatioDesc(2);
      }
      
      private function RatioDesc(param1:int) : String
      {
         var _loc4_:int = 0;
         var _loc3_:Object = null;
         var _loc2_:Array = SoulSkillControl.getInstance().getCiTiaoRatioDescByType(param1);
         var _loc5_:String = "";
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc3_ = _loc2_[_loc4_];
            _loc5_ = _loc5_ + "   " + _loc3_["Name"] + ":" + _loc3_["Ratio"] + "%";
            if((_loc4_ + 1) % 4 == 0)
            {
               _loc5_ += "\n";
            }
            _loc4_++;
         }
         return _loc5_;
      }
      
      private function onItemChange(param1:LocalEvent) : void
      {
         m_haveCostNum = DataBackpackControl.getInstance().getCountBySubType(m_costId);
         if(m_haveCostNum >= m_costNum)
         {
            m_textMaterial0.htmlText = "<font color=\'#FFFFFF\'>" + m_costNum + "</font>/" + m_haveCostNum;
         }
         else
         {
            m_textMaterial0.htmlText = "<font color=\'#FF0000\'>" + m_costNum + "</font>/" + m_haveCostNum;
         }
         if(m_haveCostNum >= m_costNum * 5)
         {
            m_textMaterial1.htmlText = "<font color=\'#FFFFFF\'>" + m_costNum * 5 + "</font>/" + m_haveCostNum;
         }
         else
         {
            m_textMaterial1.htmlText = "<font color=\'#FF0000\'>" + m_costNum * 5 + "</font>/" + m_haveCostNum;
         }
      }
      
      private function onOpenDict(param1:MouseEvent) : void
      {
         SoulSkillControl.getInstance().openDictPanel();
      }
      
      private function onGoClickHandler1(param1:MouseEvent) : void
      {
         if(m_slotData.ball.soulBallLv >= 60)
         {
            if(m_haveCostNum < m_costNum)
            {
               BackpackControl.getInstance().showAlert(m_costId,true);
            }
            else
            {
               EnhanceSend.requestLottery(m_skillData.slot,m_skillData.enhanceSkillSlot,1,m_selectBoxIndex);
               selectType = 0;
            }
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("武魂等级等于大于60级才可进行灵炼");
         }
      }
      
      private function onGoClickHandler5(param1:MouseEvent) : void
      {
         if(m_slotData.ball.soulBallLv >= 60)
         {
            if(m_haveCostNum < m_costNum * 5)
            {
               BackpackControl.getInstance().showAlert(m_costId,true);
            }
            else
            {
               EnhanceSend.requestLottery(m_skillData.slot,m_skillData.enhanceSkillSlot,5,m_selectBoxIndex);
               selectType = 1;
            }
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("武魂等级等于大于60级才可进行灵炼");
         }
      }
      
      private function updateCardInfo() : void
      {
         var _loc7_:int = 0;
         _loc7_ = 0;
         var _loc8_:Array = null;
         var _loc1_:int = 0;
         _loc7_ = 0;
         _loc7_ = 0;
         _loc8_ = null;
         var _loc6_:String = SoulSkillControl.getInstance().m_lotterySoulItemUid;
         var _loc3_:int = SoulSkillControl.getInstance().m_lotteryEnhanceSlotId;
         m_showProtect = 0;
         var _loc11_:int = _loc3_;
         if(_loc6_ == m_slotData.ball.specId && _loc3_ == m_skillData.enhanceSkillSlot)
         {
            _loc7_ = 1;
            while(_loc7_ <= 5)
            {
               m_cardList[_loc7_ - 1].resetData();
               _loc7_++;
            }
            _loc7_ = 1;
            while(_loc7_ <= 5)
            {
               _loc8_ = m_cardIdList[_loc7_ - 1];
               if(_loc8_ != null)
               {
                  _loc1_ = int(_loc8_[3]);
                  m_cardList[_loc1_ - 1].update(_loc8_);
                  if(_loc8_[1] > m_showProtect)
                  {
                     m_showProtect = _loc8_[1];
                  }
               }
               _loc7_++;
            }
         }
         else
         {
            _loc7_ = 1;
            while(_loc7_ <= 5)
            {
               m_cardList[_loc7_ - 1].resetData();
               _loc7_++;
            }
            _loc7_ = 1;
            while(_loc7_ <= 5)
            {
               _loc11_ = m_skillData.enhanceSkillSlot;
               _loc8_ = m_currentInfoArr[m_skillData.enhanceSkillSlot - 1][_loc7_ - 1];
               if(_loc8_ != null)
               {
                  m_cardList[_loc7_ - 1].update(_loc8_);
                  if(_loc8_[1] > m_showProtect)
                  {
                     m_showProtect = _loc8_[1];
                  }
               }
               _loc7_++;
            }
         }
         var _loc4_:int = m_qualityType;
         if(m_showProtect > m_qualityType)
         {
            _loc4_ = m_showProtect;
         }
         var _loc2_:int = SoulSkillControl.getInstance().getNextNums(_loc4_,m_allInfoArr[_loc11_ - 1][3]);
         var _loc10_:int = 0;
         var _loc9_:Array = [];
         if(m_skillData.enhanceSkillSlot == 1)
         {
            _loc9_ = SoulSkillControl.getInstance().m_xingYuanWishList1;
         }
         else
         {
            _loc9_ = SoulSkillControl.getInstance().m_xingYuanWishList2;
         }
         _loc10_ = 35 - _loc9_[2];
         var _loc5_:String = this.getQualityName(_loc4_ + 1);
         if(_loc4_ <= 6)
         {
            m_textDesc.text = "※再灵炼" + _loc2_ + "次后必出" + _loc5_ + "品质";
            m_textDesc.visible = true;
         }
         else
         {
            if(_loc9_[0] == 0)
            {
               m_textDesc.text = "※设置心愿后可进行灵炼";
            }
            else
            {
               m_textDesc.text = "※再灵炼" + _loc10_ + "次后必出心愿";
            }
            m_textDesc.visible = true;
         }
      }
      
      public function AnimationStart() : void
      {
         updateSubmitInfo(false);
         setTimeUpdateSub();
      }
      
      private function setTimeUpdateSub() : void
      {
         if(selectType == 1)
         {
            setTimeout(function():void
            {
               updateSubmitInfo(true);
            },800);
         }
         else
         {
            setTimeout(function():void
            {
               updateSubmitInfo(true);
            },500);
         }
      }
      
      private function updateSubmitInfo(param1:Boolean) : void
      {
         if(param1)
         {
            m_btnRequest1.filters = null;
            m_btnRequest5.filters = null;
         }
         else
         {
            m_btnRequest1.filters = ColorTool.FILTER_GREY_COLOR;
            m_btnRequest5.filters = ColorTool.FILTER_GREY_COLOR;
         }
         m_btnRequest1.enabled = param1;
         m_btnRequest5.enabled = param1;
      }
      
      private function onSelect(param1:MouseEvent) : void
      {
         m_selectBoxIndex = !m_selectBoxIndex;
         EnhanceSend.requestOutStanding(m_skillData.slot,m_skillData.enhanceSkillSlot,m_selectBoxIndex);
      }
      
      private function updateZhanliData() : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc6_:Array = [];
         var _loc2_:Array = [];
         var _loc1_:Array = [];
         var _loc5_:Array = [];
         _loc4_ = 0;
         while(_loc4_ < 3)
         {
            _loc6_[_loc4_] = SoulSkillControl.getInstance().getAttrNumberAdd(m_allInfoArr[_loc4_][1],m_allInfoArr[_loc4_][2]);
            if(_loc6_[_loc4_] != null)
            {
               _loc3_ = int(_loc6_[_loc4_][0]);
               _loc5_[_loc4_] = [_loc3_,this.getCompareCombat(_loc6_[_loc4_]),_loc6_[_loc4_][1]];
            }
            _loc4_++;
         }
         this.getZhanLiDesc(_loc5_);
      }
      
      private function getCompareCombat(param1:Array) : int
      {
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc7_:int = 0;
         var _loc6_:int = 0;
         var _loc9_:int = 0;
         var _loc8_:int = 0;
         var _loc10_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:Array = [];
         if(param1 != null)
         {
            _loc3_[param1[0]] = int(param1[1]);
            _loc5_ = int(_loc3_[100]);
            _loc4_ = int(_loc3_[102]);
            _loc7_ = int(_loc3_[103]);
            _loc6_ = int(_loc3_[107]);
            _loc9_ = int(_loc3_[105]);
            _loc8_ = int(_loc3_[104]);
            _loc10_ = int(_loc3_[106]);
            return int((_loc5_ + _loc4_ * 40 + _loc7_ * 8 + (_loc6_ + _loc9_ + _loc8_ + _loc10_) * 6) / 15);
         }
         return 0;
      }
      
      private function getZhanLiDesc(param1:Array) : void
      {
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         var _loc7_:int = 0;
         var _loc4_:int = 0;
         var _loc8_:Array = [];
         var _loc3_:Array = [];
         var _loc2_:int = 0;
         if(param1)
         {
            _loc8_ = param1;
            _loc6_ = 0;
            while(_loc6_ < _loc8_.length)
            {
               if(_loc8_[_loc6_])
               {
                  _loc3_.push([_loc8_[_loc6_][0],_loc8_[_loc6_][1],_loc8_[_loc6_][2]]);
               }
               _loc6_++;
            }
         }
         _loc5_ = 0;
         while(_loc5_ < 3)
         {
            m_textAttr[_loc5_].visible = false;
            m_textAttr[_loc5_].text = 0;
            m_textAttrName[_loc5_].visible = false;
            m_textAttrName[_loc5_].text = 0;
            m_mcAttrIcon[_loc5_].visible = false;
            m_mcAttrIcon[_loc5_].gotoAndStop(1);
            _loc5_++;
         }
         _loc7_ = 0;
         while(_loc7_ < _loc3_.length)
         {
            m_textAttr[_loc7_].visible = true;
            m_textAttr[_loc7_].text = _loc3_[_loc7_][2];
            m_textAttrName[_loc7_].visible = true;
            m_mcAttrIcon[_loc7_].visible = true;
            _loc4_ = 0;
            while(_loc4_ < 7)
            {
               if(ATTR[_loc4_][1] == _loc3_[_loc7_][0])
               {
                  m_textAttrName[_loc7_].text = ATTR[_loc4_][2] + ":";
                  m_mcAttrIcon[_loc7_].gotoAndStop(ATTR[_loc4_][3]);
               }
               _loc4_++;
            }
            _loc2_ += _loc3_[_loc7_][1];
            _loc7_++;
         }
         SoulAttrCalculater.getInstance().calcAttr(m_slotData.ball);
         m_textZhanLi.text = SoulAttrCalculater.getInstance().combat;
         m_textJiaCheng.text = _loc2_;
      }
      
      private function getQualityName(param1:int) : String
      {
         var _loc2_:String = "无";
         switch(param1)
         {
            case 0:
               _loc2_ = "无";
               break;
            case 1:
               _loc2_ = "普通";
               break;
            case 2:
               _loc2_ = "精琢";
               break;
            case 3:
               _loc2_ = "无暇";
               break;
            case 4:
               _loc2_ = "绝伦";
               break;
            case 5:
               _loc2_ = "完美1星";
               break;
            case 6:
               _loc2_ = "完美2星";
               break;
            case 7:
               _loc2_ = "完美3星";
         }
         return _loc2_;
      }
   }
}

