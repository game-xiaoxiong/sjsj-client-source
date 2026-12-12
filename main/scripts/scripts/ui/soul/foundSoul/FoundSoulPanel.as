package ui.soul.foundSoul
{
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.skill.SkillData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import data.soul.SoulSlotXmlData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.soulStarSplendor.SoulStarSplendorBackPackData;
   import func.soulStarSplendor.SoulStarSplendorControl;
   import func.soulStarSplendor.SoulStarSplendorSend;
   import ui.shop.ShopControl;
   import uiComponent.F_displayPlugin;
   import uiComponent.button.F_button;
   import uiComponent.checkBox.F_checkBoxGroup;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   import utils.ColorTool;
   import utils.StringUtil;
   
   public class FoundSoulPanel extends F_displayPlugin
   {
      
      private static const FOUND_SOUL_MAX_STAR:int = 3;
      
      private static const FOUND_SOUL_MAX_POINT:int = 7;
      
      private static const ATTR_NAME:Array = ["气血:","攻击:","防御:","暴击:","闪避:","坚韧:","命中:"];
      
      private static const ADD_POINT_ATTR_NAME:Array = ["MAX_HP","ATK","DEF","CRITICAL","PARRY","TEN","HIT"];
      
      private var m_content:MovieClip;
      
      private var mcCost:MovieClip;
      
      private var m_btn:F_button;
      
      private var m_btnGo:F_button;
      
      private var m_starPoint:MovieClip;
      
      private var m_starPoint1:MovieClip;
      
      private var m_starList:Array;
      
      private var m_pointList:Array;
      
      private var m_attr:Array;
      
      private var m_attrList:Array;
      
      private var m_skilList:Array;
      
      private var m_txtAttrVec:Vector.<F_label>;
      
      private var m_tipList:Vector.<F_itemTip>;
      
      private var m_help:F_itemTip;
      
      private var kSoulData:SoulSlotData;
      
      private var soulXmlData:SoulSlotXmlData;
      
      private var m_curId:int;
      
      private var m_curSkill:int;
      
      private var m_curLevel:int;
      
      private var m_curPoint:int;
      
      private var m_curNum:int;
      
      private var m_canUp:Boolean;
      
      private var m_selectBoxIndex:int;
      
      private var costNumText1:F_label;
      
      private var costNumText2:F_label;
      
      private var m_btnAnd:MovieClip;
      
      private var costNumItem1:F_absGrid;
      
      private var costNumItem2:F_absGrid;
      
      private var m_checkboxGroup:F_checkBoxGroup;
      
      public function FoundSoulPanel(param1:MovieClip)
      {
         super(param1);
         m_content = param1;
         initUI();
      }
      
      protected function initUI() : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         var _loc1_:F_itemTip = null;
         var _loc3_:F_label = null;
         _loc2_ = 0;
         m_help = new F_itemTip(m_content["fla_btnHelp"]);
         m_help.tipWidth = 300;
         m_help.tipContent = "<font color=\'#00FF00\'>说明如下：</font> \n1.灵魂星辉分为3个星级，每个星级共有7个魂轨\n2.点亮魂轨可提升对应的属性，激活星级可激活对应的星辉技能\n3.点亮魂轨需要消耗对应数量的星辉碎片，若武魂星辉碎片不足，可勾选消耗通用星辉碎片替代\n4.灵魂星辉碎片可通过星辉阁获取";
         m_btn = new F_button(m_content["fla_mcBtn"] as SimpleButton);
         m_btn.addEventListener("click",onFoundSoulClick);
         m_btnGo = new F_button(m_content["fla_BtnGoStarSplendor"] as SimpleButton);
         m_btnGo.addEventListener("click",onGoClick);
         m_starPoint = m_content["fla_mcStarPoint"];
         m_starList = [];
         m_pointList = [];
         m_attr = [];
         m_skilList = [];
         _loc2_ = 1;
         while(_loc2_ <= 3)
         {
            m_starList[_loc2_ - 1] = m_starPoint["fla_mcStar" + _loc2_];
            m_starList[_loc2_ - 1].visible = false;
            m_skilList[_loc2_ - 1] = m_content["fla_mcSkill" + _loc2_];
            m_skilList[_loc2_ - 1]["fla_mcSkillIcon"] = new F_absGrid(1,m_content["fla_mcSkill" + _loc2_]["fla_mcSkillIcon"]);
            _loc2_++;
         }
         m_tipList = new Vector.<F_itemTip>();
         _loc2_ = 1;
         while(_loc2_ <= 7)
         {
            m_pointList[_loc2_ - 1] = m_starPoint["fla_mcPoint" + _loc2_];
            _loc1_ = new F_itemTip(m_pointList[_loc2_ - 1]);
            _loc1_.tipWidth = 200;
            _loc1_.tipContent = "";
            m_tipList.push(_loc1_);
            _loc2_++;
         }
         m_txtAttrVec = new Vector.<F_label>();
         _loc2_ = 1;
         while(_loc2_ <= 7)
         {
            m_attr[_loc2_ - 1] = m_content["fla_mcAdd" + _loc2_];
            m_attr[_loc2_ - 1]["fla_mcAttr"].text = ATTR_NAME[_loc2_ - 1];
            _loc3_ = new F_label(m_attr[_loc2_ - 1]["fla_mcAttrV"]);
            m_txtAttrVec.push(_loc3_);
            _loc2_++;
         }
         mcCost = m_content["fla_mcCost"];
         costNumText1 = new F_label(mcCost["fla_mcCostNum1"]);
         costNumText2 = new F_label(mcCost["fla_mcCostNum2"]);
         m_btnAnd = mcCost["fla_btnAnd"];
         costNumItem1 = new F_absGrid(1,mcCost["fla_mcCost1"]);
         costNumItem2 = new F_absGrid(1,mcCost["fla_mcCost2"]);
         m_checkboxGroup = new F_checkBoxGroup();
         m_checkboxGroup.pushCheckBoxMc(mcCost["fla_checkBox"] as MovieClip);
         m_checkboxGroup.selectLimit = 1;
         m_checkboxGroup.cleanSelected();
         m_checkboxGroup.addEventListener("click",onCheckBoxClick);
      }
      
      private function onFoundSoulClick(param1:MouseEvent) : void
      {
         var _loc2_:MallData = null;
         var _loc3_:PropBaseData = null;
         if(SoulStarSplendorControl.getInstance().isRemove(soulXmlData.soulCastingItem) == false && SoulStarSplendorBackPackData.getInstance().getItemCount(soulXmlData.soulCastingItem) < m_curNum)
         {
            _loc2_ = MallDataControl.getInstance().getMallDataById(soulXmlData.soulCastingItem);
            _loc3_ = _loc2_.prop;
            ShopControl.getInstance().openBuyWindow(_loc3_,2,0,_loc2_,true);
            return;
         }
         SoulStarSplendorSend.requestSoulStarSplendorUp(this.kSoulData.slotId,m_selectBoxIndex);
      }
      
      private function onGoClick(param1:MouseEvent) : void
      {
         SoulStarSplendorControl.getInstance().openFrom = 0;
         SoulStarSplendorControl.getInstance().openPanel();
      }
      
      private function onCheckBoxClick(param1:MouseEvent) : void
      {
         var _loc2_:int = int(m_checkboxGroup.firstSelectedItem());
         if(_loc2_ == m_selectBoxIndex)
         {
            m_selectBoxIndex = 0;
            m_checkboxGroup.cleanSelected();
         }
         else
         {
            m_selectBoxIndex = _loc2_;
         }
         this.refresh();
      }
      
      public function clearSelectState() : void
      {
         m_selectBoxIndex = 0;
         m_checkboxGroup.cleanSelected();
      }
      
      public function refresh(param1:Boolean = false) : void
      {
         var _loc9_:int = 0;
         var _loc2_:int = 0;
         var _loc11_:SkillData = null;
         var _loc4_:PropBaseData = null;
         var _loc12_:int = 0;
         var _loc7_:int = 0;
         _loc9_ = 0;
         _loc9_ = 0;
         this.kSoulData = SoulModel.getInstance().curShowSoul;
         this.m_curId = this.kSoulData.ball.soulCastingId;
         soulXmlData = GameData.g_soulKeyBox.getValue(this.kSoulData.itemId);
         _loc9_ = 1;
         while(_loc9_ <= 3)
         {
            _loc2_ = int(soulXmlData.soulCastingSkill[_loc9_ - 1][0]);
            if(_loc2_ > 0)
            {
               _loc11_ = GameData.g_skillAll.getSkill(_loc2_);
               if(_loc11_)
               {
                  m_skilList[_loc9_ - 1]["fla_mcSkillIcon"].addOrUpdateIcon(_loc11_);
                  m_skilList[_loc9_ - 1]["fla_mcSkillName"].text = _loc11_.name;
                  m_skilList[_loc9_ - 1]["fla_mcSkillLevel"].text = "Lv." + _loc11_.level;
                  m_skilList[_loc9_ - 1]["fla_mcSkillDesc"].text = "灵魂星辉" + _loc9_ + "星激活";
               }
            }
            _loc9_++;
         }
         var _loc3_:Object = FoundSoulControl.getInstance().getFoundSoulById(this.m_curId + 1);
         if(_loc3_)
         {
            m_curNum = int(_loc3_["needNum"]);
            m_canUp = true;
         }
         else
         {
            m_curNum = 0;
            m_canUp = false;
         }
         _loc4_ = GameData.g_propList.getProp(soulXmlData.soulCastingItem);
         var _loc5_:int = SoulStarSplendorBackPackData.getInstance().getItemCount(soulXmlData.soulCastingItem);
         costNumItem1.addOrUpdateIcon(_loc4_);
         costNumItem1.addGrey = !_loc5_;
         var _loc10_:int = SoulStarSplendorControl.getInstance().soulStarSplendorNormalItem;
         _loc4_ = GameData.g_propList.getProp(_loc10_);
         var _loc6_:int = SoulStarSplendorBackPackData.getInstance().getItemCount(_loc10_);
         if(SoulStarSplendorControl.getInstance().isRemove(soulXmlData.soulCastingItem))
         {
            costNumItem1.x = 0;
            costNumText1.x = -25;
            costNumItem2.visible = true;
            costNumText2.visible = true;
            m_btnAnd.visible = true;
            (mcCost["fla_checkBox"] as MovieClip).visible = true;
         }
         else
         {
            costNumItem1.x = 38;
            costNumText1.x = 13;
            costNumItem2.visible = false;
            costNumText2.visible = false;
            m_btnAnd.visible = false;
            (mcCost["fla_checkBox"] as MovieClip).visible = false;
            clearSelectState();
         }
         costNumItem2.addOrUpdateIcon(_loc4_);
         costNumItem2.addGrey = !_loc6_;
         if(m_selectBoxIndex)
         {
            _loc12_ = _loc5_ + _loc6_;
            _loc7_ = m_curNum - _loc5_;
            if(_loc12_ >= m_curNum)
            {
               if(_loc5_ >= m_curNum)
               {
                  costNumText2.htmlText = _loc6_ + "/0";
                  costNumText1.htmlText = "<font color=\'#00FF33\'>" + _loc5_ + "</font>/" + m_curNum;
               }
               else
               {
                  costNumText2.htmlText = "<font color=\'#00FF33\'>" + _loc6_ + "</font>/" + _loc7_;
                  costNumText1.htmlText = "<font color=\'#00FF33\'>" + _loc5_ + "</font>/" + _loc5_;
               }
            }
            else if(_loc5_ <= 0)
            {
               costNumText1.htmlText = "<font color=\'#FF0000\'>" + _loc5_ + "</font>";
               costNumText2.htmlText = "<font color=\'#FF0000\'>" + _loc6_ + "</font>/" + _loc7_;
            }
            else
            {
               costNumText1.htmlText = "<font color=\'#FF0000\'>" + _loc5_ + "</font>/" + _loc5_;
               costNumText2.htmlText = "<font color=\'#FF0000\'>" + _loc6_ + "</font>/" + _loc7_;
            }
         }
         else
         {
            if(_loc5_ < m_curNum)
            {
               costNumText1.htmlText = "<font color=\'#FF0000\'>" + _loc5_ + "</font>/" + m_curNum;
            }
            else
            {
               costNumText1.htmlText = "<font color=\'#00FF33\'>" + _loc5_ + "</font>/" + m_curNum;
            }
            costNumText2.htmlText = _loc6_;
         }
         var _loc8_:Object = FoundSoulControl.getInstance().getFoundSoulById(this.m_curId);
         if(_loc8_)
         {
            m_curLevel = int(_loc8_["starLevel"]);
            m_curPoint = int(_loc8_["point"]);
         }
         else
         {
            m_curLevel = 0;
            m_curPoint = 0;
         }
         if(m_curPoint == 7)
         {
            m_curLevel = m_curLevel + 1;
            m_curPoint = 0;
         }
         if(m_curLevel > 3)
         {
            m_curPoint = 7;
         }
         _loc9_ = 1;
         while(_loc9_ <= 7)
         {
            m_pointList[_loc9_ - 1].filters = ColorTool.FILTER_GREY_COLOR;
            if(_loc9_ <= m_curPoint)
            {
               m_pointList[_loc9_ - 1].filters = null;
            }
            _loc9_++;
         }
         _loc9_ = 1;
         while(_loc9_ <= 3)
         {
            m_skilList[_loc9_ - 1]["fla_mcSkillIcon"].content.filters = ColorTool.FILTER_GREY_COLOR;
            m_starList[_loc9_ - 1].visible = false;
            if(_loc9_ < m_curLevel)
            {
               m_skilList[_loc9_ - 1]["fla_mcSkillIcon"].content.filters = null;
               m_starList[_loc9_ - 1].visible = true;
            }
            _loc9_++;
         }
         this.refreshAttr();
      }
      
      public function refreshAttr() : void
      {
         var _loc7_:int = 0;
         var _loc4_:Object = null;
         var _loc2_:String = null;
         var _loc3_:Array = null;
         _loc7_ = 0;
         _loc4_ = null;
         _loc3_ = null;
         _loc7_ = 0;
         var _loc5_:Array = [0,0,0,0,0,0,0];
         var _loc1_:Array = FoundSoulControl.getInstance().getFoundSoulConfList();
         var _loc6_:int = Math.floor(this.m_curId / 7) * 7;
         if(_loc6_ > (3 - 1) * 7)
         {
            _loc6_ = (3 - 1) * 7;
         }
         _loc7_ = 0;
         while(_loc7_ < 7)
         {
            _loc4_ = _loc1_[_loc6_ + _loc7_];
            if(_loc4_)
            {
               _loc2_ = "<font size = \'14\'>点亮魂轨提升";
               _loc3_ = StringUtil.extractStringToArray(_loc4_["attr"]);
               if(_loc3_[0] == "ADD")
               {
                  switch(_loc3_[1])
                  {
                     case ADD_POINT_ATTR_NAME[0]:
                        _loc2_ += ATTR_NAME[0] + "+" + int(_loc3_[2]);
                        break;
                     case ADD_POINT_ATTR_NAME[1]:
                        _loc2_ += ATTR_NAME[1] + "+" + int(_loc3_[2]);
                        break;
                     case ADD_POINT_ATTR_NAME[2]:
                        _loc2_ += ATTR_NAME[2] + "+" + int(_loc3_[2]);
                        break;
                     case ADD_POINT_ATTR_NAME[3]:
                        _loc2_ += ATTR_NAME[3] + "+" + int(_loc3_[2]);
                        break;
                     case ADD_POINT_ATTR_NAME[4]:
                        _loc2_ += ATTR_NAME[4] + "+" + int(_loc3_[2]);
                        break;
                     case ADD_POINT_ATTR_NAME[5]:
                        _loc2_ += ATTR_NAME[5] + "+" + int(_loc3_[2]);
                        break;
                     case ADD_POINT_ATTR_NAME[6]:
                        _loc2_ += ATTR_NAME[6] + "+" + int(_loc3_[2]);
                  }
               }
               m_tipList[_loc7_].tipContent = _loc2_ + "</font>";
            }
            _loc7_++;
         }
         _loc7_ = 0;
         while(_loc7_ < this.m_curId)
         {
            _loc4_ = _loc1_[_loc7_];
            if(_loc4_)
            {
               _loc3_ = StringUtil.extractStringToArray(_loc4_["attr"]);
               if(_loc3_[0] == "ADD")
               {
                  switch(_loc3_[1])
                  {
                     case ADD_POINT_ATTR_NAME[0]:
                        var _loc8_:* = 0;
                        var _loc9_:* = _loc5_[_loc8_] + int(_loc3_[2]);
                        _loc5_[_loc8_] = _loc9_;
                        break;
                     case ADD_POINT_ATTR_NAME[1]:
                        _loc9_ = 1;
                        _loc8_ = _loc5_[_loc9_] + int(_loc3_[2]);
                        _loc5_[_loc9_] = _loc8_;
                        break;
                     case ADD_POINT_ATTR_NAME[2]:
                        _loc8_ = 2;
                        _loc9_ = _loc5_[_loc8_] + int(_loc3_[2]);
                        _loc5_[_loc8_] = _loc9_;
                        break;
                     case ADD_POINT_ATTR_NAME[3]:
                        _loc9_ = 3;
                        _loc8_ = _loc5_[_loc9_] + int(_loc3_[2]);
                        _loc5_[_loc9_] = _loc8_;
                        break;
                     case ADD_POINT_ATTR_NAME[4]:
                        _loc8_ = 4;
                        _loc9_ = _loc5_[_loc8_] + int(_loc3_[2]);
                        _loc5_[_loc8_] = _loc9_;
                        break;
                     case ADD_POINT_ATTR_NAME[5]:
                        _loc9_ = 5;
                        _loc8_ = _loc5_[_loc9_] + int(_loc3_[2]);
                        _loc5_[_loc9_] = _loc8_;
                        break;
                     case ADD_POINT_ATTR_NAME[6]:
                        _loc8_ = 6;
                        _loc9_ = _loc5_[_loc8_] + int(_loc3_[2]);
                        _loc5_[_loc8_] = _loc9_;
                  }
               }
            }
            _loc7_++;
         }
         _loc7_ = 0;
         while(_loc7_ < _loc5_.length)
         {
            (this.m_txtAttrVec[_loc7_] as F_label).text = _loc5_[_loc7_].toString();
            _loc7_++;
         }
      }
   }
}

