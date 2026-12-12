package ui.soul
{
   import cfg.Global;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.soul.DeityWeaponXmlData;
   import data.soul.SoulLevelXmlData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import data.soul.SoulSlotXmlData;
   import data.soulAttrCalculater.SoulAttrCalculater;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import func.godWeapon.GodWeaponControl;
   import net.protocol.soul.Send;
   import newFunc.deityWeapon.DeityWeaponControl;
   import newFunc.deityWeapon.DeityWeaponData;
   import ui.properties.TypeSetting;
   import uiComponent.F_displayPlugin;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_GridPack;
   import uiComponent.group.F_numGroup;
   import uiComponent.movieClip.F_godWeaponFrame;
   import uiComponent.text.F_label;
   
   public class SoulGodWeaponPanel extends F_displayPlugin
   {
      
      private var m_kMainView:MovieClip;
      
      private var m_soulName:F_label;
      
      private var m_soulLevel:F_label;
      
      private var m_weaponKind:F_label;
      
      private var m_mcWeaponKind:Bitmap;
      
      private var m_soulHp:F_label;
      
      private var m_soulMp:F_label;
      
      private var m_txtGodWeaponTips:F_label;
      
      private var m_attrVect:Vector.<F_label>;
      
      private var m_equipVect:Vector.<F_label>;
      
      private var m_kCombatEff:F_numGroup;
      
      private var m_vecTreasure:Vector.<F_GridPack>;
      
      private var m_mcWeaponShow:F_godWeaponFrame;
      
      private var m_mcGodWeapon:MovieClip;
      
      private var m_btnWeaponSoul:MovieClip;
      
      private var m_btnInscription:MovieClip;
      
      private var m_qualityHolder:MovieClip;
      
      private var m_weaponSoulLevel:MovieClip;
      
      private var m_btnOneClickEquipment:F_button;
      
      private var m_kParent:SoulPanel;
      
      public function SoulGodWeaponPanel(param1:MovieClip, param2:SoulPanel)
      {
         super(param1);
         m_kMainView = param1;
         m_kParent = param2;
         InitUI();
         RegisterEvent();
      }
      
      private function InitUI() : void
      {
         var _loc3_:F_GridPack = null;
         var _loc1_:int = 0;
         var _loc4_:F_label = null;
         m_soulLevel = new F_label(m_kMainView["fla_textSoulLevel"]);
         m_soulLevel.bold = true;
         m_mcGodWeapon = m_kMainView["fla_mcGodWeapon"];
         m_weaponKind = new F_label(m_mcGodWeapon["fla_textWeaponKind"]);
         m_mcWeaponKind = new Bitmap();
         m_mcWeaponKind.x = 176;
         m_mcWeaponKind.y = -3;
         m_txtGodWeaponTips = new F_label(m_kMainView["m_txtGodWeaponTips"]);
         m_qualityHolder = m_kMainView["fla_mcQualityIcon"];
         m_kCombatEff = new F_numGroup(m_kMainView["fla_mcCombatEff"]);
         m_weaponSoulLevel = m_mcGodWeapon["fla_mcWeaponSoulLevel"];
         m_weaponSoulLevel.gotoAndStop(0);
         m_mcWeaponShow = new F_godWeaponFrame(m_mcGodWeapon["fla_mcWeaponShow"]);
         m_btnOneClickEquipment = new F_button(m_mcGodWeapon["fla_btnOneClickEquipment"]);
         m_btnOneClickEquipment.addEventListener("click",onOneClickEquipment);
         m_attrVect = new Vector.<F_label>();
         m_attrVect.push(new F_label(m_kMainView["fla_textSoulHp"]));
         m_attrVect.push(new F_label(m_kMainView["fla_textSoulMp"]));
         m_attrVect.push(new F_label(m_kMainView["fla_textAtk"]));
         m_attrVect.push(new F_label(m_kMainView["fla_textDef"]));
         m_attrVect.push(new F_label(m_kMainView["fla_textCritival"]));
         m_attrVect.push(new F_label(m_kMainView["fla_textParry"]));
         m_attrVect.push(new F_label(m_kMainView["fla_textTen"]));
         m_attrVect.push(new F_label(m_kMainView["fla_textHit"]));
         m_equipVect = new Vector.<F_label>();
         m_equipVect.push(new F_label(m_kMainView["fla_textEquipHp"]));
         m_equipVect.push(new F_label(m_kMainView["fla_textEquipMp"]));
         m_equipVect.push(new F_label(m_kMainView["fla_textEquipAtk"]));
         m_equipVect.push(new F_label(m_kMainView["fla_textEquipDef"]));
         m_equipVect.push(new F_label(m_kMainView["fla_textEquipCritival"]));
         m_equipVect.push(new F_label(m_kMainView["fla_textEquipParry"]));
         m_equipVect.push(new F_label(m_kMainView["fla_textEquipTen"]));
         m_equipVect.push(new F_label(m_kMainView["fla_textEquipHit"]));
         m_btnWeaponSoul = m_mcGodWeapon["fla_btnWeaponSoul"];
         m_btnWeaponSoul.buttonMode = true;
         m_btnInscription = m_mcGodWeapon["fla_btnInscription"];
         m_btnInscription.buttonMode = true;
         var _loc2_:int = 0;
         m_vecTreasure = new Vector.<F_GridPack>();
         _loc1_ = 0;
         while(_loc1_ < 6)
         {
            _loc2_ = _loc1_ + 1;
            _loc3_ = new F_GridPack(_loc2_,m_mcGodWeapon["fla_mcTreasure" + _loc2_]);
            m_vecTreasure.push(_loc3_);
            _loc3_.buttonMode = true;
            _loc3_.funClcik = OnGridTreasureClicked;
            _loc3_.addEventListener("click",OnBtnTreasureClicked);
            _loc1_++;
         }
         for each(_loc4_ in m_equipVect)
         {
            _loc4_.bold = true;
         }
         for each(_loc4_ in m_attrVect)
         {
            _loc4_.bold = true;
         }
      }
      
      private function onOneClickEquipment(param1:MouseEvent) : void
      {
         Send.sendQuickEquipmentTreasure();
      }
      
      private function RegisterEvent() : void
      {
         m_btnWeaponSoul.addEventListener("click",OnBtnWeaponSoulClicked);
         m_btnInscription.addEventListener("click",OnBtnInscriptionClicked);
      }
      
      public function Update() : void
      {
         var _loc9_:SoulLevelXmlData = null;
         var _loc11_:int = 0;
         var _loc1_:String = null;
         var _loc20_:PropBaseData = null;
         var _loc18_:* = null;
         var _loc3_:int = 0;
         var _loc7_:DeityWeaponData = null;
         var _loc12_:PropBaseData = null;
         var _loc8_:DeityWeaponXmlData = null;
         var _loc6_:String = null;
         var _loc13_:F_GridPack = null;
         var _loc17_:PropBaseData = null;
         var _loc5_:SoulSlotData = SoulModel.getInstance().curShowSoul;
         if(_loc5_ == null || _loc5_.ball == null)
         {
            return;
         }
         SoulAttrCalculater.getInstance().calcAttr(_loc5_.ball);
         var _loc15_:int = int(_loc5_.ball.soulBallLv);
         if(_loc15_ == 100)
         {
            _loc9_ = SoulModel.getInstance().getLevelKeyBox().getValue(100);
         }
         else
         {
            _loc9_ = SoulModel.getInstance().getLevelKeyBox().getValue(_loc5_.ball.soulBallLv + 1);
         }
         var _loc21_:String = "";
         var _loc10_:SoulSlotXmlData = SoulModel.getInstance().getAttrKeyBox().getValue(_loc5_.itemId);
         _loc11_ = int(SoulModel.getInstance().travelerExp(_loc5_.ball,_loc9_.exp));
         if(_loc5_.ball.soulRebirth > 0)
         {
            _loc11_ = int(SoulModel.getInstance().travelerExp(_loc5_.ball,_loc9_.rebirthExp));
         }
         m_soulLevel.text = _loc5_.ball.soulBallLv.toString() + "/100";
         var _loc16_:Array = [];
         var _loc14_:int = int(_loc5_.ball.inscriptionNum);
         var _loc22_:Array = [];
         var _loc4_:int = 0;
         _loc4_ = 0;
         while(_loc4_ <= 7)
         {
            _loc16_[_loc4_] = 0;
            _loc4_++;
         }
         SoulAttrCalculater.getInstance().getWeaponSoulAttr(_loc5_.ball.soulBallLv,_loc5_.ball.weaponSoulLevel,_loc16_);
         _loc4_ = 0;
         while(_loc4_ < _loc14_)
         {
            if(_loc5_.ball.getInscriptionHole(_loc4_ + 1) == _loc10_.country)
            {
               _loc22_.push(_loc4_ + 1);
            }
            _loc4_++;
         }
         SoulAttrCalculater.getInstance().getInscription(_loc22_,_loc16_);
         _loc4_ = 1;
         while(_loc4_ <= 6)
         {
            _loc1_ = _loc5_.ball.getSoulTreasure(_loc4_);
            _loc20_ = GameData.g_goodsList.getItem(_loc1_);
            if(_loc20_)
            {
               SoulAttrCalculater.getInstance().getSoulTreasureAttr(_loc20_.itemId,_loc20_.treasureLevel,_loc5_.ball.weaponSoulLevel,_loc16_);
            }
            _loc4_++;
         }
         _loc4_ = 0;
         while(_loc4_ <= 7)
         {
            m_attrVect[_loc4_].text = String(_loc16_[_loc4_]);
            _loc4_++;
         }
         _loc3_ = 0;
         while(_loc3_ < m_equipVect.length)
         {
            m_equipVect[_loc3_].text = "";
            _loc3_++;
         }
         var _loc2_:int = _loc5_.ball.soulBallExp * 100 / _loc11_;
         m_weaponKind.text = _loc5_.ball.soulBallWeapon;
         m_mcWeaponKind.bitmapData = Global.g_ResourcesManager.getResForBitmap("SJ_Soul_Weapon_Class_" + _loc10_.weaponType);
         m_kCombatEff.NumValue = GodWeaponControl.getInstance().getCombatPoint(_loc16_);
         m_btnInscription.gotoAndStop(_loc10_.country);
         var _loc19_:int = int(_loc5_.ball.weaponSoulLevel);
         if(_loc19_ > 0 && _loc19_ < 11)
         {
            m_weaponSoulLevel.gotoAndStop(_loc5_.ball.weaponSoulLevel);
         }
         else
         {
            m_weaponSoulLevel.visible = false;
         }
         if(_loc5_.ball.deityWeaponId != "")
         {
            _loc7_ = DeityWeaponControl.getInstance().getDeityWeaponData(_loc5_.ball.deityWeaponId);
            if(_loc7_)
            {
               _loc12_ = GameData.g_propList.getProp(_loc7_.itemId);
               _loc8_ = SoulModel.getInstance().getDeityWeapon().getValue(_loc7_.itemId);
               this.m_weaponKind.htmlText = TypeSetting.nameQuality(_loc12_.name,_loc7_.quality);
               m_mcWeaponShow.setAvatar(_loc8_.avatarRes);
            }
         }
         else if((_loc10_.awakeType == 2 || _loc10_.awakeMode == 2 || _loc10_.awakeType == 4 || _loc10_.awakeType == 5) && _loc5_.ball.awakeLevel >= 0)
         {
            if(_loc5_.itemId == 10014 && _loc5_.ball.superEvolutionType > 0)
            {
               m_mcWeaponShow.resetSoul(_loc5_.ball.avatarResId);
            }
            else
            {
               m_mcWeaponShow.resetSoul(_loc5_.itemId * 100 + 10,_loc5_.ball.activeDoubleShape == 1);
            }
         }
         else
         {
            m_mcWeaponShow.resetSoul(_loc5_.itemId,_loc5_.ball.activeDoubleShape == 1);
         }
         m_btnWeaponSoul.gotoAndStop(_loc5_.ball.weaponSoulType);
         _loc4_ = 1;
         while(_loc4_ <= 6)
         {
            _loc13_ = m_vecTreasure[_loc4_ - 1];
            _loc13_.lock = false;
            _loc6_ = _loc5_.ball.getSoulTreasure(_loc4_);
            if(_loc6_ != "")
            {
               _loc17_ = GameData.g_goodsList.getItem(_loc6_);
            }
            else
            {
               _loc17_ = null;
            }
            _loc13_.addOrUpdateIcon(_loc17_,6,true);
            _loc4_++;
         }
      }
      
      public function setAttrAdd(param1:Array) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < param1.length)
         {
            if(_loc2_ >= m_equipVect.length)
            {
               break;
            }
            if(param1[_loc2_] != 0)
            {
               m_equipVect[_loc2_].text = "+" + param1[_loc2_];
            }
            else
            {
               m_equipVect[_loc2_].text = "";
            }
            _loc2_++;
         }
      }
      
      public function set godWeaponShow(param1:Boolean) : void
      {
         m_mcGodWeapon.visible = param1;
      }
      
      public function setGodWeaponTips(param1:String) : void
      {
         m_txtGodWeaponTips.text = param1;
      }
      
      private function OnBtnTreasureClicked(param1:MouseEvent) : void
      {
         var _loc2_:F_GridPack = param1.target as F_GridPack;
         m_kParent.OpenSoulTreasureSmallBackpack(_loc2_.gridID);
      }
      
      private function OnGridTreasureClicked(param1:int, param2:int) : void
      {
         m_kParent.OpenSoulTreasureSmallBackpack(param1);
      }
      
      public function OnBtnInscriptionClicked(param1:MouseEvent) : void
      {
         m_kParent.OpenInscription();
      }
      
      private function OnBtnWeaponSoulClicked(param1:MouseEvent) : void
      {
         m_kParent.OpenWeaponSoul();
      }
      
      override public function set visible(param1:Boolean) : void
      {
         var _loc2_:int = 0;
         super.visible = param1;
         if(param1 == false)
         {
            _loc2_ = 1;
            while(_loc2_ <= 6)
            {
               m_vecTreasure[_loc2_ - 1].StopQualityMovie();
               _loc2_++;
            }
         }
         if(SoulControl.getInstance().openInscriptionFlag)
         {
            m_kParent.OpenInscription();
            SoulControl.getInstance().openInscriptionFlag = false;
         }
         if(SoulControl.getInstance().openWeaponSoul)
         {
            m_kParent.OpenWeaponSoul();
            SoulControl.getInstance().openWeaponSoul = false;
         }
      }
   }
}

