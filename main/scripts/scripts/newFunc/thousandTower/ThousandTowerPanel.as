package newFunc.thousandTower
{
   import cfg.Global;
   import cfg.constCFG;
   import control.load.ResetBitmap;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import data.soul.SoulSlotXmlData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.nation.UnitedNationsCFG;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   import utils.ColorTool;
   import utils.DateManage;
   import utils.StringUtil;
   
   public class ThousandTowerPanel extends CommonWindow
   {
      
      private var m_soulVec:Vector.<BattleSoulItem>;
      
      private var m_passVec:Vector.<F_absGrid>;
      
      private var m_rewardVec:Vector.<F_absGrid>;
      
      private var m_txtLayer:F_label;
      
      private var m_txtRewardLayer:F_label;
      
      private var m_txtRank:F_label;
      
      private var m_txtTime:F_label;
      
      private var m_btnRank:SimpleButton;
      
      private var m_btnStart:SimpleButton;
      
      private var m_btnChallenge:SimpleButton;
      
      private var m_mcWeapon:MovieClip;
      
      private var m_txtAddAttr:F_label;
      
      private var m_mcWeaponAdd:MovieClip;
      
      private var m_txtNationAddAttr:F_label;
      
      private var m_nationAddIcon:ResetBitmap;
      
      private var m_tipWeaponAdd:F_itemTip;
      
      private var m_tipNationAdd:F_itemTip;
      
      private var m_tipChallenge:F_itemTip;
      
      private var m_tip:F_itemTip;
      
      private var m_btnHelp:SimpleButton;
      
      private var m_mcNationRule:MovieClip;
      
      private var m_ruleVec:Vector.<ResetBitmap>;
      
      private var m_bitIndex:int;
      
      private var m_tipRule:F_itemTip;
      
      private var m_ruleDesc:String = "";
      
      private var m_allowRule:Array;
      
      private var m_limitRule:Array;
      
      private var m_limitWeapon:Array;
      
      private var m_mcLimitNation:MovieClip;
      
      private var m_limitNationVec:Vector.<MovieClip>;
      
      private var m_mcLimitWeapon:MovieClip;
      
      private var m_limitWeaponVec:Vector.<MovieClip>;
      
      private var m_limitNationCount:int;
      
      private var m_mcNationAdd:MovieClip;
      
      private var m_mcNation:MovieClip;
      
      private var m_towerXml:Object;
      
      private var m_mcGet:MovieClip;
      
      private var m_lastLimitRule:Array;
      
      private var m_lastLimitWeapon:Array;
      
      public function ThousandTowerPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc3_:int = 0;
         _loc3_ = 0;
         var _loc2_:MovieClip = null;
         var _loc1_:MovieClip = null;
         var _loc4_:int = 0;
         super.abs_initChildrenName();
         this.closeByEsc = false;
         m_soulVec = new Vector.<BattleSoulItem>();
         _loc3_ = 1;
         while(_loc3_ < 5)
         {
            m_soulVec.push(new BattleSoulItem(this.m_mainView["fla_mcSoulItem" + _loc3_],_loc3_));
            _loc3_++;
         }
         m_passVec = new Vector.<F_absGrid>();
         m_rewardVec = new Vector.<F_absGrid>();
         _loc3_ = 1;
         while(_loc3_ < 5)
         {
            m_passVec.push(new F_absGrid(_loc3_,this.m_mainView["fla_mcPassReward"]["fla_mcGrid" + _loc3_]));
            m_rewardVec.push(new F_absGrid(_loc3_,this.m_mainView["fla_mcLayerReward"]["fla_mcGrid" + _loc3_]));
            _loc3_++;
         }
         m_mcGet = this.m_mainView["fla_mcGet"];
         m_mcGet.visible = false;
         m_txtLayer = new F_label(this.m_mainView["fla_txtCurrLayer"]);
         m_txtRewardLayer = new F_label(this.m_mainView["fla_txtLayerReward"]);
         m_txtRank = new F_label(this.m_mainView["fla_txtRank"]);
         m_txtTime = new F_label(this.m_mainView["fla_txtTime"]);
         m_btnRank = this.m_mainView["fla_btnRank"] as SimpleButton;
         m_btnStart = this.m_mainView["fla_btnStart"] as SimpleButton;
         m_btnRank.addEventListener("click",onRankClick);
         m_btnStart.addEventListener("click",onStartClick);
         m_btnChallenge = this.m_mainView["fla_btnChallenge"] as SimpleButton;
         m_btnChallenge.addEventListener("click",onChallengeClick);
         m_tipChallenge = new F_itemTip(m_btnChallenge);
         m_tipChallenge.tipWidth = 160;
         m_mcWeaponAdd = this.m_mainView["fla_mcWeaponAdd"];
         m_mcWeapon = this.m_mcWeaponAdd["fla_mcWeapon"];
         m_mcWeapon.gotoAndStop(1);
         this.m_txtAddAttr = new F_label(this.m_mcWeaponAdd["fla_txtAddAttr"]);
         m_mcNationAdd = this.m_mainView["fla_mcNationAdd"];
         m_mcNation = this.m_mcNationAdd["fla_mcNation"];
         m_mcWeapon.gotoAndStop(1);
         this.m_txtNationAddAttr = new F_label(this.m_mcNationAdd["fla_txtAddAttr"]);
         m_tipWeaponAdd = new F_itemTip(m_mcWeaponAdd);
         m_tipNationAdd = new F_itemTip(m_mcNationAdd);
         this.m_tipWeaponAdd.tipWidth = 160;
         this.m_tipNationAdd.tipWidth = 160;
         m_mcLimitNation = this.m_mainView["fla_mcLimitRule"]["fla_mcLimitNation"];
         m_limitNationVec = new Vector.<MovieClip>();
         m_mcLimitWeapon = this.m_mainView["fla_mcLimitRule"]["fla_mcLimitWeapon"];
         m_limitWeaponVec = new Vector.<MovieClip>();
         _loc4_ = 1;
         while(_loc4_ < 4)
         {
            _loc2_ = m_mcLimitNation["fla_mcNation" + _loc4_];
            _loc2_.gotoAndStop(1);
            m_limitNationVec.push(_loc2_);
            _loc1_ = m_mcLimitWeapon["fla_mcWeapon" + _loc4_];
            _loc1_.gotoAndStop(1);
            m_limitWeaponVec.push(_loc1_);
            _loc4_++;
         }
         m_btnHelp = this.m_mainView["fla_btnHelp"] as SimpleButton;
         this.m_tip = new F_itemTip(m_btnHelp);
         this.m_tip.tipWidth = 320;
         this.m_tip.tipContent = "1、上阵武魂组成符合要求的阵容，进入战斗并尽量冲到更高层\n\n2、上阵某特定武器类别和国籍武魂数不超限制数量。若阵容不符合本层限制，则无法进入。每层的阵容限制可在主界面左上角查看\n\n3、每期轮回莲台的持续时间为14天，每期时间结束自动进入下期并重置层数\n\n4、玩家首次通过每一层时，可获得相应首通奖励，每一层的首通奖励仅能获得一次。玩家每通过5层，可获得冲层奖励，轮回莲台期数更新时，冲层奖励也会重置(奖励自动发送到背包)\n\n5、每层每次挑战时间限时3分钟，若超时则视为挑战失败。同一层在每次挑战时最多只能复活1次";
         m_tipRule = new F_itemTip(this.m_mainView["fla_mcLimitRule"]);
         m_tipRule.tipWidth = 220;
         Global.g_LocalEvents.addEventListener("SOUL_LIST_CHANGED",onSoulDataChanged);
         updatePanel();
      }
      
      private function onRankClick(param1:MouseEvent) : void
      {
         ThousandTowerControl.getInstance().openThousandTowerRankPanel();
      }
      
      private function onChallengeClick(param1:MouseEvent) : void
      {
         if(this.checkCanEnter(this.m_lastLimitRule,this.m_lastLimitWeapon))
         {
            ThousandTowerControl.getInstance().isCurrLayer = 1;
            ThousandTowerControl.getInstance().requestEnterLayer();
         }
      }
      
      private function onStartClick(param1:MouseEvent) : void
      {
         if(this.checkCanEnter(this.m_limitRule,this.m_limitWeapon))
         {
            ThousandTowerControl.getInstance().isCurrLayer = 0;
            ThousandTowerControl.getInstance().requestEnterLayer();
         }
      }
      
      private function onSoulDataChanged(param1:LocalEvent) : void
      {
         this.updateSoul();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "ThousandTower";
         mainViewClass = "FlaClassThousandTower";
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      override public function show() : void
      {
         super.show();
         updatePanel();
      }
      
      public function updatePanel() : void
      {
         if(this.m_mainView)
         {
            updateSoul();
            m_towerXml = ThousandTowerControl.getInstance().getThousandTowerData();
            this.m_txtLayer.text = ThousandTowerControl.getInstance().currLayer.toString();
            if(this.m_towerXml)
            {
               updateReward();
               updateAddAttr();
               updateNationRule();
            }
            refreshTime();
            updateRank();
            this.m_btnChallenge.visible = ThousandTowerControl.getInstance().currLayer > 1;
            this.m_tipChallenge.tipContent = this.getTips();
         }
      }
      
      public function updateRank() : void
      {
         if(ThousandTowerControl.getInstance().myRank > 0)
         {
            this.m_txtRank.text = "我的排名:" + ThousandTowerControl.getInstance().myRank;
         }
         else
         {
            this.m_txtRank.text = "我的排名:未上榜";
         }
      }
      
      private function updateNationRule() : void
      {
         var _loc3_:* = null;
         var _loc1_:Array = [];
         m_ruleDesc = "";
         this.clearNationRuleIcon();
         this.m_allowRule = [];
         this.m_limitRule = [];
         this.m_limitNationCount = 0;
         var _loc2_:Boolean = false;
         var _loc4_:String = "";
         if(this.m_towerXml["NoEnterRules"] != "")
         {
            this.m_limitRule = StringUtil.extractStringToNumberInArray(this.m_towerXml["NoEnterRules"]);
            showLimitNation(this.m_limitRule,this.m_limitNationVec);
            _loc2_ = true;
            _loc4_ += "上阵" + this.getNationRuleDesc2(this.m_limitRule,constCFG.NationName);
         }
         this.m_mcLimitWeapon.x = this.m_mcLimitNation.x + m_limitNationCount * 32;
         if(this.m_towerXml["LimitWeaponRule"] != "")
         {
            this.m_limitWeapon = StringUtil.extractStringToNumberInArray(this.m_towerXml["LimitWeaponRule"]);
            showLimitNation(this.m_limitWeapon,this.m_limitWeaponVec);
            if(_loc2_)
            {
               _loc4_ += "且";
            }
            _loc4_ += "上阵" + this.getNationRuleDesc2(this.m_limitWeapon,constCFG.SoulWeaponClassName);
         }
         this.m_tipRule.tipContent = "挑战规则:" + _loc4_;
      }
      
      private function showLimitNation(param1:Array, param2:Vector.<MovieClip>) : void
      {
         var _loc3_:Array = null;
         var _loc4_:MovieClip = null;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc5_:int = 0;
         _loc6_ = 0;
         while(_loc6_ < param1.length)
         {
            _loc3_ = param1[_loc6_];
            _loc7_ = 0;
            while(_loc7_ < _loc3_[1])
            {
               _loc4_ = param2[_loc5_];
               _loc4_.visible = true;
               _loc4_.gotoAndStop(_loc3_[0]);
               _loc5_++;
               m_limitNationCount = m_limitNationCount + 1;
               _loc7_++;
            }
            _loc6_++;
         }
      }
      
      private function clearNationRuleIcon() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         _loc1_ = 0;
         while(_loc1_ < this.m_limitNationVec.length)
         {
            this.m_limitNationVec[_loc1_].visible = false;
            _loc1_++;
         }
         _loc1_ = 0;
         while(_loc1_ < this.m_limitWeaponVec.length)
         {
            this.m_limitWeaponVec[_loc1_].visible = false;
            _loc1_++;
         }
      }
      
      private function getNationRuleDesc(param1:Array, param2:Array) : String
      {
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc5_:String = "";
         _loc4_ = 0;
         while(_loc4_ < param1.length)
         {
            _loc3_ = param1[_loc4_];
            _loc5_ += param2[_loc3_[0]] + "*" + _loc3_[1];
            if(_loc4_ != param1.length - 1)
            {
               _loc5_ += "、";
            }
            _loc4_++;
         }
         return _loc5_;
      }
      
      private function getNationRuleDesc2(param1:Array, param2:Array, param3:int = 0) : String
      {
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         var _loc6_:String = "";
         _loc5_ = 0;
         while(_loc5_ < param1.length)
         {
            _loc4_ = param1[_loc5_];
            _loc6_ += param2[_loc4_[0]] + "武魂小于" + _loc4_[1] + "名";
            _loc5_++;
         }
         return _loc6_;
      }
      
      private function showNationIcon(param1:Array, param2:Boolean = false) : void
      {
         var _loc3_:Array = null;
         var _loc4_:ResetBitmap = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         _loc5_ = 0;
         while(_loc5_ < param1.length)
         {
            _loc3_ = param1[_loc5_];
            _loc6_ = 0;
            while(_loc6_ < _loc3_[1])
            {
               _loc4_ = this.m_ruleVec[m_bitIndex];
               _loc4_.x = m_bitIndex * 34 - 3;
               _loc4_.getBitmapDataByStr(UnitedNationsCFG.SMALL_ICON[_loc3_[0]]);
               if(param2)
               {
                  _loc4_.filters = ColorTool.FILTER_GREY_COLOR;
               }
               else
               {
                  _loc4_.filters = null;
               }
               m_bitIndex = m_bitIndex + 1;
               _loc6_++;
            }
            _loc5_++;
         }
      }
      
      private function updateAddAttr() : void
      {
         var _loc1_:Array = null;
         var _loc2_:Array = null;
         if(this.m_towerXml["NationAddAttr"] == "")
         {
            this.m_mcNationAdd.visible = false;
         }
         else
         {
            _loc1_ = StringUtil.extractStringToNumberInArray(this.m_towerXml["NationAddAttr"]);
            this.m_mcNation.gotoAndStop(_loc1_[0][0]);
            this.m_txtNationAddAttr.text = _loc1_[0][2] * 100 + "%";
            this.m_mcNationAdd.visible = true;
            this.m_tipNationAdd.tipContent = constCFG.NationName[_loc1_[0][0]] + "武魂伤害加成+" + _loc1_[0][2] * 100 + "%";
         }
         if(this.m_towerXml["WeaponAddAttr"] == "")
         {
            this.m_mcWeaponAdd.visible = false;
         }
         else
         {
            _loc2_ = StringUtil.extractStringToNumberInArray(this.m_towerXml["WeaponAddAttr"]);
            this.m_mcWeapon.gotoAndStop(_loc2_[0][0]);
            this.m_txtAddAttr.text = _loc2_[0][2] * 100 + "%";
            if(this.m_mcNationAdd.visible)
            {
               this.m_mcWeaponAdd.x = 230;
            }
            else
            {
               this.m_mcWeaponAdd.x = 142;
            }
            this.m_mcWeaponAdd.visible = true;
            this.m_tipWeaponAdd.tipContent = constCFG.SoulWeaponClassName[_loc2_[0][0]] + "武器伤害加成+" + _loc2_[0][2] * 100 + "%";
         }
      }
      
      public function updateReward() : void
      {
         var _loc1_:Object = null;
         var _loc5_:int = 0;
         var _loc2_:Array = null;
         var _loc3_:int = 0;
         var _loc4_:Array = StringUtil.extractStringToArrayArr(this.m_towerXml["Reward"]);
         this.setRewardList(_loc4_,this.m_passVec,true);
         _loc3_ = 0;
         while(_loc3_ < 100)
         {
            _loc5_ = ThousandTowerControl.getInstance().currLayer + _loc3_;
            _loc1_ = ThousandTowerControl.getInstance().getThousandTowerData(_loc5_);
            if(_loc1_["LayerBigReward"] != "")
            {
               _loc2_ = StringUtil.extractStringToArrayArr(_loc1_["LayerBigReward"]);
               if(_loc2_ && _loc2_.length > 0)
               {
                  this.setRewardList(_loc2_,this.m_rewardVec);
                  this.m_txtRewardLayer.text = _loc5_.toString();
                  break;
               }
            }
            _loc3_++;
         }
         m_mcGet.visible = ThousandTowerControl.getInstance().passReward == 1;
      }
      
      private function setRewardList(param1:Array, param2:Vector.<F_absGrid>, param3:Boolean = false) : void
      {
         var _loc4_:PropBaseData = null;
         var _loc6_:F_absGrid = null;
         var _loc5_:int = 0;
         _loc5_ = 0;
         while(_loc5_ < 4)
         {
            _loc6_ = param2[_loc5_] as F_absGrid;
            if(param1[_loc5_])
            {
               _loc4_ = GameData.g_propList.getProp(param1[_loc5_][0]);
               _loc4_.curHeapNum = param1[_loc5_][1];
               _loc6_.addOrUpdateIcon(_loc4_);
               _loc6_.visible = true;
               if(param3 && ThousandTowerControl.getInstance().passReward == 1)
               {
                  _loc6_.content.filters = ColorTool.FILTER_GREY_COLOR;
               }
               else
               {
                  _loc6_.content.filters = null;
               }
            }
            else
            {
               _loc6_.visible = false;
            }
            _loc5_++;
         }
      }
      
      public function updateSoul() : void
      {
         var _loc1_:int = 0;
         if(this.m_mainView)
         {
            _loc1_ = 0;
            while(_loc1_ < this.m_soulVec.length)
            {
               this.m_soulVec[_loc1_].refresh();
               _loc1_++;
            }
         }
      }
      
      public function checkCanEnter(param1:Array, param2:Array) : Boolean
      {
         var _loc4_:SoulSlotData = null;
         var _loc10_:SoulSlotXmlData = null;
         var _loc6_:int = 0;
         var _loc3_:Array = null;
         var _loc8_:int = 0;
         var _loc7_:int = 0;
         var _loc5_:Array = [];
         var _loc9_:Array = [];
         var _loc13_:Boolean = false;
         _loc6_ = 1;
         while(_loc6_ < 5)
         {
            _loc4_ = SoulModel.getInstance().getSoul(_loc6_);
            if(_loc4_)
            {
               _loc10_ = SoulModel.getInstance().getAttrKeyBox().getValue(_loc4_.ball.itemId);
               if(_loc5_[_loc10_.country])
               {
                  var _loc14_:* = _loc10_.country;
                  var _loc15_:* = _loc5_[_loc14_] + 1;
                  _loc5_[_loc14_] = _loc15_;
               }
               else
               {
                  _loc5_[_loc10_.country] = 1;
               }
               if(_loc9_[_loc10_.weaponType])
               {
                  _loc15_ = _loc10_.weaponType;
                  _loc14_ = _loc9_[_loc15_] + 1;
                  _loc9_[_loc15_] = _loc14_;
               }
               else
               {
                  _loc9_[_loc10_.weaponType] = 1;
               }
            }
            _loc6_++;
         }
         var _loc11_:Boolean = true;
         var _loc12_:Boolean = true;
         _loc8_ = 0;
         while(_loc8_ < param1.length)
         {
            _loc3_ = param1[_loc8_];
            if(_loc5_[_loc3_[0]] && _loc5_[_loc3_[0]] >= _loc3_[1])
            {
               _loc11_ = false;
               break;
            }
            _loc8_++;
         }
         if(param2 != null)
         {
            _loc7_ = 0;
            while(_loc7_ < param2.length)
            {
               _loc3_ = param2[_loc7_];
               if(_loc9_[_loc3_[0]] && _loc9_[_loc3_[0]] >= _loc3_[1])
               {
                  _loc12_ = false;
                  break;
               }
               _loc7_++;
            }
         }
         if(!_loc11_ || !_loc12_)
         {
            PromptControl.getInstance().autoDestroyText("当前阵容不满足进入条件");
            return undefined;
         }
         return true;
      }
      
      public function refreshTime() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         if(this.m_txtTime)
         {
            _loc2_ = DateManage.getInstance().getCheckedNowTime().time / 1000;
            _loc1_ = ThousandTowerControl.getInstance().endTime - _loc2_;
            if(_loc1_ > 0)
            {
               this.m_txtTime.text = "剩余时间:" + DateManage.getInstance().getDistanceMinTimeStr1(_loc1_ * 1000);
            }
            else
            {
               this.m_txtTime.text = "已结束";
            }
         }
      }
      
      override public function set visible(param1:Boolean) : void
      {
         super.visible = param1;
      }
      
      private function getTips() : String
      {
         var _loc3_:int = ThousandTowerControl.getInstance().currLayer - 1;
         var _loc2_:Object = m_towerXml = ThousandTowerControl.getInstance().getThousandTowerData(_loc3_);
         m_lastLimitRule = [];
         m_lastLimitWeapon = [];
         var _loc1_:String = "";
         if(_loc2_["NoEnterRules"] != "")
         {
            this.m_lastLimitRule = StringUtil.extractStringToNumberInArray(_loc2_["NoEnterRules"]);
            _loc1_ += "限制规则:出战武魂包含" + this.getNationRuleDesc(this.m_lastLimitRule,constCFG.NationName);
         }
         if(_loc2_["LimitWeaponRule"] != "")
         {
            this.m_lastLimitWeapon = StringUtil.extractStringToNumberInArray(_loc2_["LimitWeaponRule"]);
            _loc1_ += "、" + this.getNationRuleDesc(this.m_lastLimitWeapon,constCFG.SoulWeaponClassName);
         }
         return _loc1_;
      }
   }
}

