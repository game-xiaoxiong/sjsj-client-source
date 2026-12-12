package Empowerment.base
{
   import cfg.Global;
   import cfg.constCFG;
   import control.data.DataSkillControl;
   import control.load.ResetBitmap;
   import data.BuffData;
   import data.soul.SoulAttrData;
   import data.soul.SoulLevelXmlData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import data.soul.SoulSlotXmlData;
   import data.soulAttrCalculater.SoulAttrCalculater;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.events.Event;
   import soulSkill.base.SoulSlotView;
   import uiComponent.F_displayPlugin;
   import uiComponent.text.F_label;
   import utils.StringUtil;
   
   public class SoulAttrPanel extends F_displayPlugin
   {
      
      private static const MAX_HP:int = 0;
      
      private static const MAX_MP:int = 1;
      
      private static const ATK:int = 2;
      
      private static const DEF:int = 3;
      
      private static const CRITICAL:int = 4;
      
      private static const PARRY:int = 5;
      
      private static const TEN:int = 6;
      
      private static const HIT:int = 7;
      
      private var m_attrMainView:MovieClip;
      
      private var m_soulName:F_label;
      
      private var m_soulLevel:F_label;
      
      private var m_expText:F_label;
      
      private var m_expBar:MovieClip;
      
      private var m_weaponKind:F_label;
      
      private var m_soulHp:F_label;
      
      private var m_soulMp:F_label;
      
      private var m_combatEff:F_label;
      
      private var m_attrVect:Vector.<F_label>;
      
      private var m_equipVect:Vector.<F_label>;
      
      private var m_soulAttr:Array;
      
      private var m_equipAttr:Array;
      
      private var m_buffAttrAdd:Array;
      
      private var m_buffAttrMul:Array;
      
      private var m_finalAttr:Array;
      
      private var m_maxAttr:Array;
      
      private var m_qualityHolder:MovieClip;
      
      private var m_qualityIcon:ResetBitmap;
      
      private var m_combat:int;
      
      private var m_attrGraphics:AttrGraphics;
      
      public function SoulAttrPanel(param1:MovieClip)
      {
         super(param1);
         this.m_attrMainView = param1;
         this.initUI();
      }
      
      public function get expBar() : MovieClip
      {
         return this.m_expBar;
      }
      
      public function set expBar(param1:MovieClip) : void
      {
         this.m_expBar = param1;
      }
      
      protected function initUI() : void
      {
         var _loc1_:F_label = null;
         this.m_soulName = new F_label(this.m_attrMainView["fla_textSoulName"]);
         this.m_soulLevel = new F_label(this.m_attrMainView["fla_textSoulLevel"]);
         this.m_soulLevel.bold = true;
         this.m_expText = new F_label(this.m_attrMainView["fla_textExp"]);
         this.m_expText.bold = true;
         this.m_weaponKind = new F_label(this.m_attrMainView["fla_textWeaponKind"]);
         this.m_expBar = this.m_attrMainView["fla_mcExpBar"];
         this.m_combatEff = new F_label(this.m_attrMainView["fla_textCombatEff"]);
         this.m_combatEff.bold = true;
         this.m_qualityHolder = this.m_attrMainView["fla_mcQualityIcon"];
         this.m_attrVect = new Vector.<F_label>();
         this.m_attrVect.push(new F_label(this.m_attrMainView["fla_textSoulHp"]));
         this.m_attrVect.push(new F_label(this.m_attrMainView["fla_textSoulMp"]));
         this.m_attrVect.push(new F_label(this.m_attrMainView["fla_textAtk"]));
         this.m_attrVect.push(new F_label(this.m_attrMainView["fla_textDef"]));
         this.m_attrVect.push(new F_label(this.m_attrMainView["fla_textCritival"]));
         this.m_attrVect.push(new F_label(this.m_attrMainView["fla_textParry"]));
         this.m_attrVect.push(new F_label(this.m_attrMainView["fla_textTen"]));
         this.m_attrVect.push(new F_label(this.m_attrMainView["fla_textHit"]));
         this.m_equipVect = new Vector.<F_label>();
         this.m_equipVect.push(new F_label(this.m_attrMainView["fla_textEquipHp"]));
         this.m_equipVect.push(new F_label(this.m_attrMainView["fla_textEquipMp"]));
         this.m_equipVect.push(new F_label(this.m_attrMainView["fla_textEquipAtk"]));
         this.m_equipVect.push(new F_label(this.m_attrMainView["fla_textEquipDef"]));
         this.m_equipVect.push(new F_label(this.m_attrMainView["fla_textEquipCritival"]));
         this.m_equipVect.push(new F_label(this.m_attrMainView["fla_textEquipParry"]));
         this.m_equipVect.push(new F_label(this.m_attrMainView["fla_textEquipTen"]));
         this.m_equipVect.push(new F_label(this.m_attrMainView["fla_textEquipHit"]));
         for each(_loc1_ in this.m_equipVect)
         {
            _loc1_.bold = true;
         }
         for each(_loc1_ in this.m_attrVect)
         {
            _loc1_.bold = true;
         }
         this.m_attrGraphics = new AttrGraphics();
         this.m_qualityIcon = new ResetBitmap();
         this.m_qualityHolder.addChild(this.m_qualityIcon);
         this.m_attrMainView["fla_mcAttrHolder"].addChild(this.m_attrGraphics);
      }
      
      public function update(param1:Event = null) : void
      {
         var _loc2_:SoulSlotData = SoulSlotView.slotData;
         if(_loc2_ == null || _loc2_.ball == null)
         {
            return;
         }
         this.updateFinalAttr(_loc2_);
         Global.g_LocalEvents.addEventListener(LocalEvent.SOUL_EQUIP_CHANGED,this.update);
      }
      
      override public function destroy() : void
      {
         super.destroy();
         Global.g_LocalEvents.removeEventListener(LocalEvent.SOUL_EQUIP_CHANGED,this.update);
      }
      
      private function calcFinalAttr() : void
      {
         var _loc1_:int = MAX_HP;
         while(_loc1_ <= HIT)
         {
            this.m_finalAttr[_loc1_] = (this.m_soulAttr[_loc1_] + this.m_equipAttr[_loc1_] + this.m_buffAttrAdd[_loc1_]) * (1 + this.m_buffAttrMul[_loc1_]);
            _loc1_++;
         }
      }
      
      private function updateFinalAttr(param1:SoulSlotData) : void
      {
         var _loc2_:SoulLevelXmlData = null;
         var _loc7_:F_label = null;
         var _loc8_:int = 0;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         SoulAttrCalculater.getInstance().calcAttr(param1.ball);
         var _loc3_:int = int(param1.ball.soulBallLv);
         if(_loc3_ == 100)
         {
            _loc2_ = SoulModel.getInstance().getLevelKeyBox().getValue(100);
         }
         else
         {
            _loc2_ = SoulModel.getInstance().getLevelKeyBox().getValue(param1.ball.soulBallLv + 1);
         }
         var _loc4_:String = "";
         var _loc5_:SoulSlotXmlData = SoulModel.getInstance().getAttrKeyBox().getValue(param1.itemId);
         this.m_soulName.text = _loc5_.name;
         this.m_soulLevel.text = param1.ball.soulBallLv.toString();
         var _loc6_:int = int(SoulAttrCalculater.ATTR_START);
         while(_loc6_ <= SoulAttrCalculater.ATTR_END)
         {
            this.m_attrVect[_loc6_].text = String(SoulAttrCalculater.getInstance().getFinalAttr(_loc6_));
            _loc6_++;
         }
         this.m_combatEff.text = SoulAttrCalculater.getInstance().combat.toString();
         _loc8_ = 0;
         while(_loc8_ < this.m_equipVect.length)
         {
            _loc11_ = int(SoulAttrCalculater.getInstance().getEquipAttr(_loc8_));
            if(_loc11_ != 0)
            {
               this.m_equipVect[_loc8_].text = "( +" + String(_loc11_) + " )";
            }
            else
            {
               this.m_equipVect[_loc8_].text = "";
            }
            _loc8_++;
         }
         var _loc9_:int = int(SoulModel.getInstance().travelerExp(param1.ball,_loc2_.exp));
         if(param1.ball.soulRebirth > 0)
         {
            _loc9_ = int(SoulModel.getInstance().travelerExp(param1.ball,_loc2_.rebirthExp));
         }
         _loc10_ = param1.ball.soulBallExp * 100 / _loc9_;
         if(_loc3_ < 100)
         {
            this.m_expText.text = param1.ball.soulBallExp.toString() + "/" + _loc9_;
         }
         else
         {
            this.m_expText.text = "满级";
         }
         this.m_weaponKind.text = param1.ball.soulBallWeapon;
         this.m_expBar.gotoAndStop(_loc10_);
         this.m_qualityIcon.getBitmapDataByStr(constCFG.getQualityIcon(param1.ball));
         if(_loc5_.isGhost > 0)
         {
            this.m_qualityIcon.y = -5;
         }
         else
         {
            this.m_qualityIcon.y = 0;
         }
         this.m_attrGraphics.updateAttr(SoulAttrCalculater.getInstance().finalAttrArr,SoulAttrCalculater.getInstance().equipAttrArr,SoulAttrCalculater.getInstance().maxAttrArr,param1.ball.soulBallLv);
      }
      
      private function calcAttr(param1:SoulSlotData) : void
      {
         this.resetAttr();
         this.calcSoulAttr(param1);
         this.calcBuffAttr(param1);
         this.calcFinalAttr();
      }
      
      private function resetAttr() : void
      {
         this.m_soulAttr = new Array(0,0,0,0,0,0,0,0);
         this.m_soulAttr[MAX_MP] = 100;
         this.m_equipAttr = new Array(0,0,0,0,0,0,0,0);
         this.m_buffAttrAdd = new Array(0,0,0,0,0,0,0,0);
         this.m_buffAttrMul = new Array(0,0,0,0,0,0,0,0);
         this.m_finalAttr = new Array(0,0,0,0,0,0,0,0);
         this.m_maxAttr = new Array(0,0,0,0,0,0,0,0);
      }
      
      private function clearAttr() : void
      {
         this.m_soulAttr.length = 0;
         this.m_equipAttr.length = 0;
         this.m_buffAttrAdd.length = 0;
         this.m_buffAttrMul.length = 0;
         this.m_finalAttr.length = 0;
         this.m_soulAttr = null;
         this.m_equipAttr = null;
         this.m_buffAttrAdd = null;
         this.m_buffAttrMul = null;
         this.m_finalAttr = null;
      }
      
      private function calcSoulAttr(param1:SoulSlotData) : void
      {
         var _loc2_:SoulAttrData = SoulModel.getInstance().getSoulAttr(param1.ball);
         this.m_soulAttr[MAX_HP] = _loc2_.hp;
         this.m_soulAttr[ATK] = _loc2_.atk;
         this.m_soulAttr[DEF] = _loc2_.def;
         this.m_soulAttr[CRITICAL] = _loc2_.knowing;
         this.m_soulAttr[PARRY] = _loc2_.jouk;
         this.m_soulAttr[TEN] = _loc2_.ten;
         this.m_soulAttr[HIT] = _loc2_.hit;
         this.m_soulAttr[MAX_MP] = _loc2_.mp;
         _loc2_ = SoulModel.getInstance().getMaxAttr(param1.ball);
         this.m_maxAttr[MAX_HP] = _loc2_.hp;
         this.m_maxAttr[ATK] = _loc2_.atk;
         this.m_maxAttr[DEF] = _loc2_.def;
         this.m_maxAttr[CRITICAL] = _loc2_.knowing;
         this.m_maxAttr[PARRY] = _loc2_.jouk;
         this.m_maxAttr[TEN] = _loc2_.ten;
         this.m_maxAttr[HIT] = _loc2_.hit;
         this.m_maxAttr[MAX_MP] = _loc2_.mp;
      }
      
      private function addEquipAttrArr(param1:Array) : void
      {
         var _loc2_:int = 0;
         while(_loc2_ < param1.length)
         {
            this.addEquipOneAttr(param1[_loc2_]);
            _loc2_++;
         }
      }
      
      private function addEquipOneAttr(param1:String) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Array = StringUtil.extractStringToArray(param1,",");
         if(_loc2_[0] == "ADD")
         {
            _loc3_ = this.getAttrIdx(_loc2_[1]);
            this.m_equipAttr[_loc3_] += int(_loc2_[2]);
         }
         else if(_loc2_[0] == "MUL")
         {
         }
      }
      
      private function calcBuffAttr(param1:SoulSlotData) : void
      {
         var _loc4_:int = 0;
         var _loc5_:BuffData = null;
         var _loc6_:Array = null;
         var _loc7_:int = 0;
         var _loc8_:Array = null;
         var _loc9_:int = 0;
         var _loc2_:Array = param1.ball.soulBallPassiveSkill;
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc4_ = int(_loc2_[_loc3_]);
            _loc5_ = DataSkillControl.getInstance().readBuffCFG(_loc4_);
            if(_loc5_)
            {
               _loc6_ = _loc5_.values;
               _loc7_ = 0;
               while(_loc7_ < _loc6_.length)
               {
                  _loc8_ = StringUtil.extractStringToArray(_loc6_[_loc7_]);
                  _loc9_ = this.getAttrIdx(_loc8_[1]);
                  if(_loc8_[0] == "ADD")
                  {
                     this.m_buffAttrAdd[_loc9_] += parseFloat(_loc8_[2]);
                  }
                  else if(_loc8_[0] == "MUL")
                  {
                     this.m_buffAttrMul[_loc9_] += parseFloat(_loc8_[2]);
                  }
                  _loc7_++;
               }
            }
            _loc3_++;
         }
      }
      
      private function getAttrIdx(param1:String) : int
      {
         var _loc2_:int = MAX_HP;
         switch(param1)
         {
            case "MAX_HP":
               _loc2_ = MAX_HP;
               break;
            case "MAX_MP":
               _loc2_ = MAX_MP;
               break;
            case "ATK":
               _loc2_ = ATK;
               break;
            case "DEF":
               _loc2_ = DEF;
               break;
            case "CRITICAL":
               _loc2_ = CRITICAL;
               break;
            case "PARRY":
               _loc2_ = PARRY;
               break;
            case "TEN":
               _loc2_ = TEN;
               break;
            case "HIT":
               _loc2_ = HIT;
         }
         return _loc2_;
      }
   }
}

