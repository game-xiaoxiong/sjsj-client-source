package ui.soul.soulInfo
{
   import cfg.Global;
   import cfg.constCFG;
   import control.data.DataBackpackControl;
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import control.mouse.icon.AbsIconMove;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.propData.PropFitData;
   import data.soul.AbilityData;
   import data.soul.SoulAbilityExtend;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import data.soul.SoulSlotXmlData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.utils.Dictionary;
   import func.handBook.HandBookModule;
   import func.handBook.SoulSectGuideControl;
   import net.protocol.soul.Send;
   import newFunc.ActivitySend;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import ui.shop.ShopControl;
   import ui.soul.SoulControl;
   import ui.soul.base.QuickBuySlot;
   import ui.soul.soulForce.ElementIcon;
   import uiComponent.F_displayPlugin;
   import uiComponent.ProgressBar.F_progressBar;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.grid.F_absGridSoul;
   import uiComponent.text.F_label;
   import uiComponent.text.F_limitNumberInput;
   import uiComponent.tip.F_itemTip;
   import utils.ColorTool;
   
   public class SoulForcePanel extends F_displayPlugin
   {
      
      private static var SOUL_BROKEN_ITEM:int = 12247;
      
      public static const SOUL_EXTEND_FORCE_ITEM:Array = [12244,12245,12246];
      
      private var m_mainView:MovieClip;
      
      private var m_useBtn:F_button;
      
      private var m_quickBuyBtn:F_button;
      
      private var m_elementInfo:F_label;
      
      private var m_expBar:F_progressBar;
      
      private var m_qualityExpBar:F_progressBar;
      
      private var m_expText:F_label;
      
      private var m_qualityExpText:F_label;
      
      private var m_gridList:Vector.<F_absGrid>;
      
      private var m_item:F_absGrid;
      
      private var m_num:F_limitNumberInput;
      
      private var m_add:F_button;
      
      private var m_minus:F_button;
      
      private var m_addExp:F_label;
      
      private var m_selectedItem:PropBaseData;
      
      private var m_buySlot1:QuickBuySlot;
      
      private var m_buySlot2:QuickBuySlot;
      
      private var m_elementIcon1:ElementIcon;
      
      private var m_elementIcon2:ElementIcon;
      
      private var m_elementIcon3:ElementIcon;
      
      private var m_lockSoulForce2:MovieClip;
      
      private var m_lockSoulForce2tip:F_itemTip;
      
      private var m_soulSlot:F_absGridSoul;
      
      private var m_isMoJing:Boolean = false;
      
      private var m_mcLevel:MovieClip;
      
      private var m_mcLevelItem:MovieClip;
      
      private var m_mcBrokenItem:MovieClip;
      
      private var m_txtBrokenDesc:F_label;
      
      private var m_itemBroken:F_absGrid;
      
      private var m_btnBroken:F_button;
      
      private var m_btnHelp:SimpleButton;
      
      private var m_btnHelpImprove:SimpleButton;
      
      private var m_btnImprove:SimpleButton;
      
      private var m_btnSoulShop:SimpleButton;
      
      private var m_tip:F_itemTip;
      
      private var m_tipOfImprove:F_itemTip;
      
      private var m_mcTitle:MovieClip;
      
      private var m_qualityState1:MovieClip;
      
      private var m_qualityState2:MovieClip;
      
      private var m_qualityState3:MovieClip;
      
      private var m_purperEff1:MovieClip;
      
      private var m_purperEff2:MovieClip;
      
      private var m_purperEff3:MovieClip;
      
      private var m_goldEff1:MovieClip;
      
      private var m_goldEff2:MovieClip;
      
      private var m_goldEff3:MovieClip;
      
      private var m_qualityList:Array;
      
      private var m_qualityObj:Object;
      
      private var m_txtImprove:F_label;
      
      private var m_mcSectItem:SoulSectItem;
      
      private var m_mcSectGuideItem:SoulSectGuideItem;
      
      private var m_sectXml:Object;
      
      private var m_brokenCost:int;
      
      private var m_ownCount:int;
      
      private var m_mallBrokenItem:MallData;
      
      private var m_txtItemWay:F_label;
      
      private var m_level:int;
      
      private var m_soulForce1:int = 0;
      
      private var m_soulForce2:int = 0;
      
      private var m_selectSoulForcePos:int = 1;
      
      private var _beastData:Array;
      
      public function SoulForcePanel(param1:MovieClip)
      {
         super(param1);
         m_mainView = param1;
         initUI();
      }
      
      private function updateSoulPowerQuality(param1:int, param2:int, param3:int) : void
      {
         var _loc4_:String = "#FFFFFF";
         switch(param3 - 1)
         {
            case 0:
            case 1:
               _loc4_ = "#FFFFFF";
               break;
            case 2:
               _loc4_ = "#00FF00";
               break;
            case 3:
               _loc4_ = "#29C5FF";
               break;
            case 4:
               _loc4_ = "#9900FF";
               break;
            case 5:
               _loc4_ = "#FF6600";
         }
         m_elementInfo.htmlText = "<font color=\'" + _loc4_ + "\'>" + SoulAbilityExtend.getInstance().getDataByIndex(param1).abilityName + " Lv" + param2 + "</font>";
      }
      
      public function update() : void
      {
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         var _loc3_:PropBaseData = null;
         var _loc7_:int = 0;
         var _loc18_:AbilityData = null;
         var _loc16_:Array = null;
         var _loc12_:Number = NaN;
         var _loc5_:String = null;
         var _loc15_:int = 0;
         var _loc9_:int = 0;
         var _loc8_:int = 0;
         m_selectedItem = null;
         m_qualityList = SoulShopControl.getInstance().expData;
         var _loc6_:int = int(SoulModel.getInstance().curShowSoul.ball.getExtendAbilityIndex());
         var _loc14_:int = int(SoulModel.getInstance().curShowSoul.ball.getExtendAbilityLevel());
         var _loc17_:int = int(SoulModel.getInstance().curShowSoul.ball.soulBallAbilityExp);
         _loc18_ = SoulAbilityExtend.getInstance().getDataByIndex(_loc6_);
         var _loc1_:int = int(SoulModel.getInstance().curShowSoul.ball.m_soulImproveQuality);
         m_soulForce1 = SoulModel.getInstance().curShowSoul.ball.getExtendAbilityIndexFirst();
         m_soulForce2 = SoulModel.getInstance().curShowSoul.ball.getExtendAbilityIndexSecond();
         m_selectSoulForcePos = SoulModel.getInstance().curShowSoul.ball.soulForcePos;
         var _loc13_:int = m_soulForce1 > m_soulForce2 ? m_soulForce1 : m_soulForce2;
         if(_loc13_ == 0)
         {
            _loc13_ = _loc6_;
         }
         var _loc2_:AbilityData = SoulAbilityExtend.getInstance().getDataByIndex(_loc13_);
         this.m_level = _loc14_;
         if(_loc14_ == 0)
         {
            m_elementInfo.visible = false;
            m_expText.visible = false;
            m_expBar.visible = false;
         }
         else
         {
            _loc10_ = int(_loc2_.expArr[_loc14_ - 1]);
            m_elementInfo.visible = true;
            m_expText.visible = true;
            m_expBar.visible = true;
            m_expBar.maxValue = _loc10_;
            m_expBar.nowValue = _loc17_;
            m_expText.text = _loc17_ + "/" + _loc10_;
            this.updateSoulPowerQuality(_loc6_,_loc14_,_loc1_);
         }
         m_qualityObj = m_qualityList[_loc1_ - 1];
         if(m_qualityObj)
         {
            if(_loc1_ == 6)
            {
               m_qualityExpBar.maxValue = SoulShopControl.getInstance().getImproveQualityExp(5);
               m_qualityExpBar.nowValue = SoulShopControl.getInstance().getImproveQualityExp(5);
               m_qualityExpText.text = m_qualityExpBar.nowValue + "/" + m_qualityExpBar.maxValue;
               m_btnImprove.enabled = false;
               m_btnImprove.mouseEnabled = false;
               m_btnImprove.filters = F_button.FILTER_GREY_COLOR;
            }
            else
            {
               m_qualityExpBar.maxValue = SoulShopControl.getInstance().getImproveQualityExp(int(m_qualityObj["Id"]));
               m_qualityExpBar.nowValue = SoulModel.getInstance().curShowSoul.ball.m_soulPointNum;
               m_qualityExpText.text = m_qualityExpBar.nowValue + "/" + m_qualityExpBar.maxValue;
               m_btnImprove.enabled = true;
               m_btnImprove.mouseEnabled = true;
               m_btnImprove.filters = null;
            }
            _loc11_ = int(m_qualityObj["Color"]);
            m_qualityState1.gotoAndStop(_loc11_);
            m_qualityState2.gotoAndStop(_loc11_);
            if(m_soulForce2 != 0)
            {
               m_qualityState3.gotoAndStop(_loc11_);
            }
            else
            {
               m_qualityState3.gotoAndStop(1);
            }
            m_purperEff1.visible = _loc11_ == 4;
            m_purperEff2.visible = _loc11_ == 4;
            m_purperEff3.visible = _loc11_ == 4 && m_soulForce2 != 0;
            m_goldEff1.visible = _loc11_ == 5;
            m_goldEff2.visible = _loc11_ == 5;
            m_goldEff3.visible = _loc11_ == 5 && m_soulForce2 != 0;
            _loc3_ = SoulModel.getInstance().curShowSoul.ball;
            _loc7_ = int(_loc3_.getExtendAbilityIndex());
            _loc18_ = SoulAbilityExtend.getInstance().getDataByIndex(_loc7_);
            _loc16_ = _loc18_.abilitys[_loc14_ - 1];
            _loc12_ = Number(SoulShopControl.getInstance().getImproveQualityRate(_loc1_));
            _loc5_ = "";
            _loc9_ = 0;
            while(_loc9_ < _loc16_.length)
            {
               _loc15_ = int(_loc16_[_loc9_]);
               if(_loc15_ > 0)
               {
                  _loc5_ += getAttrName(_loc9_) + int(_loc12_ * 100) + "%\n";
               }
               _loc9_++;
            }
            m_txtImprove.text = "品质加成:+" + int(_loc12_ * 100) + "%";
            m_txtImprove.visible = false;
         }
         this.m_mcLevelItem.visible = true;
         this.m_mcBrokenItem.visible = false;
         m_sectXml = null;
         var _loc4_:Boolean = this.checkShowSoulSect(_loc14_);
         this.m_mcLevel.visible = !_loc4_;
         this.m_mcSectItem.visible = _loc4_;
         this.m_mcTitle.gotoAndStop(1);
         if(_loc4_)
         {
            this.m_mcTitle.gotoAndStop(2);
            this.m_mcSectItem.setSectData(m_sectXml,_loc14_);
         }
         else
         {
            this.m_mcTitle.gotoAndStop(1);
            if(m_sectXml)
            {
               _loc8_ = int(SoulModel.getInstance().curShowSoul.ball.abilityBrokenLvl);
               if((_loc14_ == 10 || _loc14_ == 12 || _loc14_ == 14) && _loc8_ < _loc14_)
               {
                  this.m_mcLevelItem.visible = false;
                  this.m_mcBrokenItem.visible = true;
                  this.m_ownCount = DataBackpackControl.getInstance().getCountBySubType(SOUL_BROKEN_ITEM);
                  if(this.m_ownCount >= this.m_brokenCost)
                  {
                     m_itemBroken.getGridIcon().setForceIconText("<font color=\'#00ff00\'>" + m_ownCount + "/" + m_brokenCost + "</font>");
                  }
                  else
                  {
                     m_itemBroken.getGridIcon().setForceIconText("<font color=\'#ff0000\'>" + m_ownCount + "/" + m_brokenCost + "</font>");
                  }
                  this.m_mcTitle.gotoAndStop(2);
               }
            }
         }
         if(m_sectXml && _loc14_ == 10 && SoulSectGuideControl.getInstance().showOpen)
         {
            this.m_mcSectGuideItem.setSectData(m_sectXml,_loc14_);
            this.m_mcSectGuideItem.visible = true;
            ActivitySend.requestExchange(102,3);
            SoulSectGuideControl.getInstance().showOpen = false;
         }
         else
         {
            this.m_mcSectGuideItem.visible = false;
         }
         updateGrid();
      }
      
      private function getAttrName(param1:int) : String
      {
         var _loc2_:Array = constCFG.SoulAttrName;
         return _loc2_[param1];
      }
      
      private function checkShowSoulSect(param1:int) : Boolean
      {
         var _loc2_:int = 0;
         if(param1 >= 10)
         {
            m_sectXml = HandBookModule.getInstance().getSoulEnableSect(SoulModel.getInstance().curShowSoul.itemId);
            if(m_sectXml)
            {
               _loc2_ = HandBookModule.getInstance().getSoulSectLevel(int(m_sectXml["Id"]));
               switch(param1 - 10)
               {
                  case 0:
                     m_brokenCost = 1;
                     this.m_txtBrokenDesc.text = "魂力等级上限提升至12级";
                     return _loc2_ < 2;
                  case 2:
                     m_brokenCost = 1;
                     this.m_txtBrokenDesc.text = "魂力等级上限提升至14级";
                     return _loc2_ < 3;
                  case 4:
                     m_brokenCost = 2;
                     this.m_txtBrokenDesc.text = "魂力等级上限提升至15级";
                     return _loc2_ < 4;
               }
            }
         }
         return false;
      }
      
      private function initUI() : void
      {
         var _loc2_:String = null;
         var _loc4_:F_absGrid = null;
         var _loc3_:int = 0;
         m_mcLevel = m_mainView["fla_mcLevel"];
         m_mcLevelItem = m_mcLevel["fla_mcLevelItem"];
         m_mcBrokenItem = m_mcLevel["fla_mcBrokenItem"];
         m_mcBrokenItem.visible = false;
         m_mcSectItem = new SoulSectItem(m_mainView["fla_mcSoulSect"]);
         m_mcSectItem.visible = false;
         m_mcSectGuideItem = new SoulSectGuideItem(m_mainView["fla_mcSoulSectGuide"]);
         m_mcSectGuideItem.visible = false;
         m_txtBrokenDesc = new F_label(this.m_mcBrokenItem["fla_textBrokenDesc"]);
         m_itemBroken = new F_absGrid(0,m_mcBrokenItem["fla_mcGrid"]);
         var _loc1_:PropBaseData = GameData.g_propList.getProp(SOUL_BROKEN_ITEM);
         m_itemBroken.addOrUpdateIcon(_loc1_);
         this.m_mallBrokenItem = MallDataControl.getInstance().getMallDataById(SOUL_BROKEN_ITEM);
         m_btnBroken = new F_button(m_mcBrokenItem["fla_btnBroken"]);
         m_btnBroken.addEventListener("click",onBrokenItem);
         this.m_btnHelp = m_mcBrokenItem["fla_btnBrokenHelp"] as SimpleButton;
         this.m_tip = new F_itemTip(m_btnHelp);
         this.m_tip.tipWidth = 320;
         this.m_tip.tipContent = "1、武魂在满足对应魂力等级、英雄志羁绊等级和材料需求后，可进行魂力突破，解锁魂力等级上限\n\n2、突破10级后的魂解进行魂力提升的材料将更换为魂力精魄\n\n3、突破10级后的魂解进行替换时，不影响10级前的经验等级";
         this.m_btnHelpImprove = m_mainView["fla_btnHelp"] as SimpleButton;
         this.m_tipOfImprove = new F_itemTip(m_btnHelpImprove);
         this.m_tipOfImprove.tipWidth = 320;
         this.m_tipOfImprove.tipContent = "1、魂力品质可提升到初品、良品、优品、上品和极品，获得对应的品质加成为：+10%、+25%、+45%、+70%、+100%\n\n2、使用品质灵丹、品质金丹、高级洗魂珠进行提升，品质灵丹只能提升到优品，品质金丹可提升到上品\n\n3、使用高级洗魂珠洗魂可额外获得20魂点\n\n4、只有当前出战魂解才能进行魂力洗炼";
         m_btnImprove = m_mainView["fla_btnImprove"] as SimpleButton;
         m_btnImprove.addEventListener("click",onImprove);
         m_btnSoulShop = m_mainView["fla_btnSoulShop"] as SimpleButton;
         m_btnSoulShop.addEventListener("click",onGoSoulShop);
         this.m_mcTitle = this.m_mainView["fla_mcTitle"];
         this.m_mcTitle.gotoAndStop(1);
         m_num = new F_limitNumberInput(m_mcLevelItem["fla_textItemNum"]);
         m_add = new F_button(m_mcLevelItem["fla_btnAdd"]);
         m_minus = new F_button(m_mcLevelItem["fla_btnMinus"]);
         m_item = new F_absGrid(0,m_mcLevelItem["fla_mcGrid"]);
         m_addExp = new F_label(m_mcLevelItem["fla_textTotalExp"]);
         m_num.addEventListener("change",refreshAddExp);
         m_txtItemWay = new F_label(m_mcLevel["fla_txtItemWay"]);
         m_expBar = new F_progressBar(m_mainView["fla_mcExpBar"]);
         m_expText = new F_label(m_mainView["fla_textExp"]);
         m_elementInfo = new F_label(m_mainView["fla_txtElementLevel"]);
         m_elementInfo.bold = true;
         m_useBtn = new F_button(m_mcLevelItem["fla_btnUse"]);
         m_useBtn.addEventListener("click",onUseItem);
         m_quickBuyBtn = new F_button(m_mcLevel["fla_btnQuickBuy"]);
         m_quickBuyBtn.addEventListener("click",onQucikBuyBtnClick);
         m_gridList = new Vector.<F_absGrid>();
         _loc3_ = 1;
         while(_loc3_ <= 3)
         {
            _loc2_ = "fla_mcGrid" + _loc3_.toString();
            _loc4_ = new F_absGrid(0,m_mcLevel[_loc2_]);
            _loc4_.buttonMode = true;
            _loc4_.gridID = _loc3_ - 1;
            _loc4_.funClcik = onGridClick;
            m_gridList.push(_loc4_);
            _loc3_++;
         }
         m_num.text = "0";
         m_num.limitMaxNum = 0;
         m_add.addEventListener("click",onAddNumClick);
         m_minus.addEventListener("click",onMiusNumClick);
         m_buySlot1 = new QuickBuySlot(m_mainView["fla_mcBuyItem1"],1019);
         m_buySlot2 = new QuickBuySlot(m_mainView["fla_mcBuyItem2"],1020);
         m_elementIcon1 = new ElementIcon();
         m_elementIcon2 = new ElementIcon();
         m_elementIcon3 = new ElementIcon();
         m_mainView["fla_mcElementSlo1"]["fla_mcIconHolder"].addChild(m_elementIcon1);
         m_mainView["fla_mcElementSlo2"]["fla_mcIconHolder"].addChild(m_elementIcon2);
         m_mainView["fla_mcElementSlo3"]["fla_mcIconHolder"].addChild(m_elementIcon3);
         m_elementIcon3.buttonMode = true;
         m_elementIcon3.addEventListener("click",onElement2);
         m_lockSoulForce2 = m_mainView["fla_mcLockSoulForce2"];
         m_lockSoulForce2.buttonMode = true;
         m_lockSoulForce2.addEventListener("click",onElement2);
         m_lockSoulForce2tip = new F_itemTip(m_mainView["fla_mcLockSoulForce2"]);
         m_lockSoulForce2tip.tipContent = "点击开启魂解孔位";
         m_soulSlot = new F_absGridSoul(m_mainView["fla_mcSoulSlot"]);
         m_soulSlot.visible = false;
         m_txtImprove = new F_label(m_mainView["fla_txtImprove"]);
         m_qualityExpBar = new F_progressBar(m_mainView["fla_mcQualityExpBar"]);
         m_qualityExpText = new F_label(m_mainView["fla_qualityExpText"]);
         m_qualityExpText.text = "";
         m_qualityState1 = m_mainView["fla_mcQuality1"];
         m_qualityState1.gotoAndStop(1);
         m_qualityState2 = m_mainView["fla_mcQuality2"];
         m_qualityState2.gotoAndStop(1);
         m_qualityState3 = m_mainView["fla_mcQuality3"];
         m_qualityState3.gotoAndStop(1);
         m_purperEff1 = m_mainView["fla_mcPurperQuality1"];
         m_purperEff2 = m_mainView["fla_mcPurperQuality2"];
         m_purperEff3 = m_mainView["fla_mcPurperQuality3"];
         m_purperEff1.visible = false;
         m_purperEff2.visible = false;
         m_purperEff3.visible = false;
         m_goldEff1 = m_mainView["fla_mcGoldQuality1"];
         m_goldEff2 = m_mainView["fla_mcGoldQuality2"];
         m_goldEff3 = m_mainView["fla_mcGoldQuality3"];
         m_goldEff1.visible = false;
         m_goldEff2.visible = false;
         m_goldEff3.visible = false;
         Global.g_LocalEvents.addEventListener("updatePackNum",onItemChange);
      }
      
      private function updateGrid() : void
      {
         var _loc7_:F_absGrid = null;
         var _loc6_:int = 0;
         var _loc8_:PropBaseData = null;
         var _loc2_:int = 0;
         var _loc4_:AbsIconMove = null;
         var _loc1_:Array = null;
         var _loc3_:SoulSlotXmlData = SoulModel.getInstance().getAttrKeyBox().getValue(SoulModel.getInstance().curShowSoul.itemId);
         if(_loc3_.soulballExp && _loc3_.soulballExp.length > 0)
         {
            _loc1_ = _loc3_.soulballExp;
            m_isMoJing = true;
         }
         else
         {
            _loc1_ = constCFG.SOUL_FORCE_ITEM;
            m_isMoJing = false;
         }
         this.m_txtItemWay.text = "提升材料可在远航15级以上挑战副本冒险中获得";
         if(this.m_level >= 10 && this.m_sectXml)
         {
            _loc1_ = SOUL_EXTEND_FORCE_ITEM;
            this.m_txtItemWay.text = "提升材料可在每天的军营拍卖活动中获得";
         }
         _loc6_ = 0;
         while(_loc6_ < 3)
         {
            _loc7_ = m_gridList[_loc6_];
            _loc4_ = _loc7_.getGridIcon();
            _loc2_ = int(_loc1_[_loc7_.gridID]);
            _loc8_ = GameData.g_propList.getProp(_loc2_);
            _loc8_.curHeapNum = DataBackpackControl.getInstance().getCountBySubType(_loc2_);
            _loc7_.addOrUpdateIcon(_loc8_);
            if(_loc8_.curHeapNum == 0)
            {
               _loc7_.getSelf().filters = ColorTool.FILTER_GREY_COLOR;
            }
            else
            {
               _loc7_.getSelf().filters = [];
            }
            _loc6_++;
         }
         m_buySlot1.update();
         m_buySlot2.update();
         m_lockSoulForce2.visible = m_soulForce2 == 0;
         var _loc5_:int = int(SoulModel.getInstance().curShowSoul.ball.getExtendAbilityLevel());
         if(m_selectSoulForcePos == 1)
         {
            SoulModel.getInstance().curShowSoul.ball.setExtendAbility(m_soulForce1,_loc5_);
         }
         else if(m_selectSoulForcePos == 2)
         {
            SoulModel.getInstance().curShowSoul.ball.setExtendAbility(m_soulForce2,_loc5_);
         }
         m_elementIcon1.update(SoulModel.getInstance().curShowSoul.ball,1);
         m_elementIcon2.update(SoulModel.getInstance().curShowSoul.ball,m_selectSoulForcePos);
         if(m_soulForce2 != 0)
         {
            m_elementIcon3.update(SoulModel.getInstance().curShowSoul.ball,2);
         }
         else
         {
            m_elementIcon3.update(null);
         }
         updateSelectedItem();
      }
      
      private function updateSelectedItem() : void
      {
         if(!m_selectedItem)
         {
            m_num.text = "0";
            m_addExp.text = "0";
            m_item.addOrUpdateIcon(m_selectedItem);
            return;
         }
         var _loc4_:int = int(SoulModel.getInstance().curShowSoul.ball.getExtendAbilityLevel());
         if(_loc4_ < 2)
         {
            m_selectedItem = null;
            m_item.addOrUpdateIcon(m_selectedItem);
            m_num.text = "0";
            m_addExp.text = "0";
            return;
         }
         m_item.addOrUpdateIcon(m_selectedItem);
         var _loc5_:String = (m_selectedItem as PropFitData).descString[0];
         var _loc1_:int = int(_loc5_.split(",")[0]);
         var _loc2_:int = getMaxExp();
         var _loc3_:int = Math.ceil(_loc2_ / _loc1_);
         if(m_selectedItem.curHeapNum < _loc3_)
         {
            _loc3_ = int(m_selectedItem.curHeapNum);
         }
         m_num.limitMaxNum = _loc3_;
         m_num.text = _loc3_.toString();
         m_addExp.text = (_loc1_ * _loc3_).toString();
      }
      
      private function getMaxExp() : int
      {
         var _loc5_:int = 0;
         var _loc1_:int = int(SoulModel.getInstance().curShowSoul.ball.getExtendAbilityIndex());
         var _loc7_:int = int(SoulModel.getInstance().curShowSoul.ball.soulBallAbilityExp);
         var _loc3_:int = int(SoulModel.getInstance().curShowSoul.ball.getExtendAbilityLevel());
         var _loc6_:int = 10;
         var _loc4_:int;
         switch((_loc4_ = int(SoulModel.getInstance().curShowSoul.ball.abilityBrokenLvl)) - 10)
         {
            case 0:
               _loc6_ = 12;
               break;
            case 2:
               _loc6_ = 14;
               break;
            case 4:
               _loc6_ = 15;
         }
         var _loc8_:AbilityData = SoulAbilityExtend.getInstance().getDataByIndex(_loc1_);
         var _loc2_:int = int(_loc8_.expArr[_loc3_ - 1]) - _loc7_;
         if(_loc3_ >= _loc6_)
         {
            _loc2_ = 0;
         }
         _loc5_ = _loc3_ + 1;
         while(_loc5_ < _loc6_)
         {
            _loc2_ += int(_loc8_.expArr[_loc5_ - 1]);
            _loc5_++;
         }
         return _loc2_;
      }
      
      private function onItemChange(param1:LocalEvent) : void
      {
         if(visible == false)
         {
            return;
         }
         update();
      }
      
      private function onQucikBuyBtnClick(param1:MouseEvent) : void
      {
         this.doQuickBuy();
      }
      
      private function doQuickBuy() : void
      {
         if(this.m_level >= 10)
         {
            SoulControl.getInstance().openQuickBuyCrystal(SOUL_EXTEND_FORCE_ITEM);
         }
         else
         {
            SoulControl.getInstance().openQuickBuyCrystal();
         }
      }
      
      private function getTips() : String
      {
         if(this.m_level >= 10)
         {
            return "晶魄";
         }
         if(m_isMoJing)
         {
            return "魔晶";
         }
         return "结晶";
      }
      
      private function onBrokenItem(param1:MouseEvent) : void
      {
         if(this.m_brokenCost > this.m_ownCount)
         {
            if(this.m_mallBrokenItem)
            {
               ShopControl.getInstance().openBuyWindow(m_mallBrokenItem.prop,2,0,m_mallBrokenItem,true);
            }
            else
            {
               PromptControl.getInstance().autoDestroyText("商品还未配置");
            }
            return;
         }
         Send.addSoulForceExp(SoulModel.getInstance().getCurSoulId(),0,0,1);
      }
      
      private function onImprove(param1:MouseEvent) : void
      {
         SoulControl.getInstance().getSoulPanel().openImproveQualityPanel(m_qualityObj);
      }
      
      private function onGoSoulShop(param1:MouseEvent) : void
      {
         SoulShopControl.getInstance().openPanel();
      }
      
      private function onUseItem(param1:MouseEvent) : void
      {
         var _loc7_:PropBaseData = null;
         var _loc4_:SoulSlotData = null;
         if(m_item.getGridIcon() == null)
         {
            PromptControl.getInstance().autoDestroyText("请放入魂力" + getTips() + "再使用");
            return;
         }
         var _loc8_:PropBaseData = m_item.getGridIcon().absIconData as PropBaseData;
         if(!_loc8_)
         {
            return;
         }
         var _loc2_:Dictionary = DataBackpackControl.getInstance().dic;
         var _loc6_:int = int(m_num.text);
         var _loc3_:int = int(_loc8_.itemId);
         if(SoulModel.getInstance().curShowSoul)
         {
            _loc4_ = SoulModel.getInstance().curShowSoul;
            if(_loc4_.ball.getExtendAbilityLevel() < 2)
            {
               PromptControl.getInstance().autoDestroyText("60级魂力解放到第二段才能使用魂力结晶");
               return;
            }
            if(_loc4_.ball.getExtendAbilityLevel() >= 15)
            {
               PromptControl.getInstance().autoDestroyText("魂力等级已经是最高级了");
               return;
            }
         }
         for each(var _loc5_:String in _loc2_)
         {
            _loc7_ = GameData.g_goodsList.getItem(_loc5_);
            if(_loc7_)
            {
               if(_loc7_.itemId == _loc3_)
               {
                  if(_loc7_.curHeapNum >= _loc6_)
                  {
                     Send.addSoulForceExp(SoulModel.getInstance().getCurSoulId(),_loc7_.index,_loc6_);
                     _loc6_ = 0;
                     break;
                  }
                  Send.addSoulForceExp(SoulModel.getInstance().getCurSoulId(),_loc7_.index,_loc7_.curHeapNum);
                  _loc6_ -= _loc7_.curHeapNum;
               }
            }
         }
      }
      
      private function onAddNumClick(param1:MouseEvent) : void
      {
         var _loc2_:int = int(m_num.text);
         var _loc3_:int = int(m_num.limitMaxNum);
         if(_loc3_ > _loc2_)
         {
            _loc2_++;
            m_num.setTextWithDispatch(String(_loc2_));
         }
      }
      
      private function onMiusNumClick(param1:MouseEvent) : void
      {
         var _loc2_:int = int(m_num.text);
         if(_loc2_ > 0)
         {
            _loc2_--;
            m_num.setTextWithDispatch(String(_loc2_));
         }
      }
      
      private function onElement1(param1:MouseEvent) : void
      {
         var _loc2_:int = int(SoulModel.getInstance().curShowSoul.slotId);
         onElementSet(_loc2_,1);
      }
      
      private function onElement2(param1:MouseEvent) : void
      {
         var _loc2_:int = int(SoulModel.getInstance().curShowSoul.slotId);
         if(m_soulForce2 == 0)
         {
            onElement2Open(_loc2_);
         }
         else
         {
            onElementSet(_loc2_,2);
         }
      }
      
      private function onElement2Open(param1:int) : void
      {
         var _str:String;
         var _prompt:PromptMsgCanCallBack;
         var _soulSlot:int = param1;
         var requestOpenSencondSoulForce:* = function():void
         {
            SoulShopSend.requestOpenSencondSoulForce(_soulSlot,_type);
         };
         var num:int = DataBackpackControl.getInstance().getCountBySubType(23172);
         var _type:int = 1;
         if(num > 0)
         {
            _str = "使用<font color=\'#FF0000\'>魂力神石*1</font>开启该魂解孔位并随机获得普通魂解，确认开启？";
            _prompt = new PromptMsgCanCallBack(_str,"提示",3);
            _prompt.yesLabel = "确认";
            PromptWindowControl.getInstance().prompt(_prompt);
            _prompt.yesCallBack = requestOpenSencondSoulForce;
         }
         else
         {
            _str = "使用<font color=\'#FF0000\'>98元宝</font>购买<font color=\'#FF0000\'>魂力神石*1</font>开启该魂解孔位并随机获得普通魂解，确认购买开启？";
            _prompt = new PromptMsgCanCallBack(_str,"提示",3);
            _prompt.yesLabel = "确认";
            PromptWindowControl.getInstance().prompt(_prompt);
            _prompt.yesCallBack = requestOpenSencondSoulForce;
            _type = 2;
         }
      }
      
      private function onElementSet(param1:int, param2:int) : void
      {
         var p1Name:String;
         var p2Name:String;
         var t:String;
         var _str:String;
         var _prompt:PromptMsgCanCallBack;
         var _soulSlot:int = param1;
         var _slot:int = param2;
         var requestSetSoulForcePos:* = function():void
         {
            SoulShopSend.requestSetSoulForcePos(_soulSlot,_slot);
         };
         var pos:int = int(SoulModel.getInstance().curShowSoul.ball.soulForcePos);
         if(pos == _slot)
         {
            PromptControl.getInstance().autoDestroyText("该魂解已出战");
            return;
         }
         p1Name = SoulAbilityExtend.getInstance().getDataByIndex(m_soulForce1).abilityName;
         p2Name = SoulAbilityExtend.getInstance().getDataByIndex(m_soulForce2).abilityName;
         if(m_selectSoulForcePos == 2)
         {
            t = p2Name;
            p2Name = p1Name;
            p1Name = t;
         }
         _str = "是否确定使用<font color=\'#FF0000\'>【" + p2Name + "】</font>替换<font color=\'#FF0000\'>【" + p1Name + "】</font>为出战魂解？";
         _prompt = new PromptMsgCanCallBack(_str,"提示",3);
         _prompt.yesLabel = "确认";
         PromptWindowControl.getInstance().prompt(_prompt);
         _prompt.yesCallBack = requestSetSoulForcePos;
      }
      
      private function refreshAddExp(param1:Event) : void
      {
         var _loc3_:int = int(m_num.text);
         if(_loc3_ <= 0)
         {
            m_addExp.text = "0";
            return;
         }
         var _loc4_:String = (m_selectedItem as PropFitData).descString[0];
         var _loc2_:int = int(_loc4_.split(",")[0]);
         m_addExp.text = String(_loc2_ * _loc3_);
      }
      
      private function onGridClick(param1:int, param2:int) : void
      {
         m_selectedItem = GameData.g_propList.getProp(param2);
         m_selectedItem.curHeapNum = DataBackpackControl.getInstance().getCountBySubType(param2);
         if(m_selectedItem.curHeapNum == 0)
         {
            this.doQuickBuy();
            return;
         }
         var _loc3_:SoulSlotData = SoulModel.getInstance().curShowSoul;
         if(_loc3_.ball.getExtendAbilityLevel() < 2)
         {
            PromptControl.getInstance().autoDestroyText("武魂60级开启2段魂力解放后才能使用魂力" + getTips());
            return;
         }
         updateSelectedItem();
      }
      
      override public function destroy() : void
      {
         super.destroy();
         visible = false;
      }
   }
}

