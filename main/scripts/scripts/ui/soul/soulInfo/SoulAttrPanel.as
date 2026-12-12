package ui.soul.soulInfo
{
   import cfg.Global;
   import cfg.constCFG;
   import control.data.DataSoulPalace;
   import control.gp.GPControl;
   import control.load.ResetBitmap;
   import control.room.RoomControl;
   import data.GameData;
   import data.beast.BeastXmlData;
   import data.skill.SkillData;
   import data.soul.SoulLevelXmlData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import data.soul.SoulSlotXmlData;
   import data.soulAttrCalculater.SoulAttrCalculater;
   import data.vip.VipEvent;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import func.newOrbment.NewOrbmentControl;
   import module.ModuleManager;
   import module.StaticModule;
   import newFunc.mentalMethod.MentalMethodControl;
   import ui.base.UIFactory;
   import ui.newSoulSkill.SoulSkillControl;
   import ui.prompt.PromptControl;
   import ui.setting.value.GameSetMemoryData;
   import ui.soul.SoulControl;
   import ui.soul.detailAttr.SoulDetailAttrControl;
   import uiComponent.F_displayPlugin;
   import uiComponent.button.F_buttonWithTip;
   import uiComponent.grid.F_GridQuick;
   import uiComponent.text.F_label;
   
   public class SoulAttrPanel extends F_displayPlugin
   {
      
      private var m_attrMainView:MovieClip;
      
      private var m_soulName:F_label;
      
      private var m_soulLevel:F_label;
      
      private var m_expText:F_label;
      
      private var m_expBar:MovieClip;
      
      private var m_weaponKind:F_label;
      
      private var m_mcWeaponKind:Bitmap;
      
      private var m_soulHp:F_label;
      
      private var m_soulMp:F_label;
      
      private var m_attrVect:Vector.<F_label>;
      
      private var m_equipVect:Vector.<F_label>;
      
      private var m_vecSkill:Vector.<F_GridQuick>;
      
      private var m_btnGPLevelUp:F_buttonWithTip;
      
      private var m_qualityHolder:MovieClip;
      
      private var m_qualityIcon:ResetBitmap;
      
      private var m_attrGraphics:AttrGraphics;
      
      private var m_btnDetail:SimpleButton;
      
      private var m_txtScore:F_label;
      
      public function SoulAttrPanel(param1:MovieClip)
      {
         super(param1);
         m_attrMainView = param1;
         initUI();
      }
      
      protected function initUI() : void
      {
         var _loc2_:int = 0;
         var _loc1_:F_GridQuick = null;
         var _loc3_:F_label = null;
         m_soulLevel = new F_label(m_attrMainView["fla_textSoulLevel"]);
         m_soulLevel.bold = true;
         m_expText = new F_label(m_attrMainView["fla_textExp"]);
         m_expText.bold = true;
         m_weaponKind = new F_label(m_attrMainView["fla_textWeaponKind"]);
         m_mcWeaponKind = new Bitmap();
         m_mcWeaponKind.y = 10;
         m_expBar = m_attrMainView["fla_mcExpBar"];
         m_qualityHolder = m_attrMainView["fla_mcQualityIcon"];
         m_attrVect = new Vector.<F_label>();
         m_attrVect.push(new F_label(m_attrMainView["fla_textSoulHp"]));
         m_attrVect.push(new F_label(m_attrMainView["fla_textSoulMp"]));
         m_attrVect.push(new F_label(m_attrMainView["fla_textAtk"]));
         m_attrVect.push(new F_label(m_attrMainView["fla_textDef"]));
         m_attrVect.push(new F_label(m_attrMainView["fla_textCritival"]));
         m_attrVect.push(new F_label(m_attrMainView["fla_textParry"]));
         m_attrVect.push(new F_label(m_attrMainView["fla_textTen"]));
         m_attrVect.push(new F_label(m_attrMainView["fla_textHit"]));
         m_equipVect = new Vector.<F_label>();
         m_equipVect.push(new F_label(m_attrMainView["fla_textEquipHp"]));
         m_equipVect.push(new F_label(m_attrMainView["fla_textEquipMp"]));
         m_equipVect.push(new F_label(m_attrMainView["fla_textEquipAtk"]));
         m_equipVect.push(new F_label(m_attrMainView["fla_textEquipDef"]));
         m_equipVect.push(new F_label(m_attrMainView["fla_textEquipCritival"]));
         m_equipVect.push(new F_label(m_attrMainView["fla_textEquipParry"]));
         m_equipVect.push(new F_label(m_attrMainView["fla_textEquipTen"]));
         m_equipVect.push(new F_label(m_attrMainView["fla_textEquipHit"]));
         m_vecSkill = new Vector.<F_GridQuick>();
         _loc2_ = 1;
         while(_loc2_ <= 6)
         {
            _loc1_ = new F_GridQuick(_loc2_,m_attrMainView["fla_mcSkill" + _loc2_]);
            m_vecSkill.push(_loc1_);
            _loc2_++;
         }
         this.m_vecSkill[0].setGridText(UIFactory.formatKeyCodeToChar(GameSetMemoryData.s_skill1_keyCode));
         this.m_vecSkill[1].setGridText(UIFactory.formatKeyCodeToChar(GameSetMemoryData.s_skill2_keyCode));
         this.m_vecSkill[2].setGridText(UIFactory.formatKeyCodeToChar(GameSetMemoryData.s_skill3_keyCode));
         this.m_vecSkill[3].setGridText(UIFactory.formatKeyCodeToChar(GameSetMemoryData.s_skill4_keyCode));
         this.m_vecSkill[4].setGridText(UIFactory.formatKeyCodeToChar(GameSetMemoryData.s_skill5_keyCode));
         this.m_vecSkill[5].setGridText(UIFactory.formatKeyCodeToChar(GameSetMemoryData.s_skill6_keyCode));
         for each(_loc3_ in m_equipVect)
         {
            _loc3_.bold = true;
         }
         for each(_loc3_ in m_attrVect)
         {
            _loc3_.bold = true;
         }
         m_attrGraphics = new AttrGraphics();
         m_qualityIcon = new ResetBitmap();
         m_btnGPLevelUp = new F_buttonWithTip(m_attrMainView["fla_btnGPLevelUp"] as SimpleButton);
         m_btnGPLevelUp.tipContent = "GP玩家可以利用能量给武魂升级";
         m_attrMainView["fla_mcAttrHolder"].addChild(m_attrGraphics);
         m_btnGPLevelUp.addEventListener("click",onLevelUpClick);
         m_btnDetail = m_attrMainView["fla_btnDetail"];
         m_btnDetail.addEventListener("click",onDetailClick);
         m_txtScore = new F_label(m_attrMainView["fla_txtScore"]);
      }
      
      public function update(param1:Event = null) : void
      {
         var _loc2_:SoulSlotData = SoulModel.getInstance().curShowSoul;
         if(_loc2_ == null || _loc2_.ball == null)
         {
            return;
         }
         this.updateFinalAttr(_loc2_);
         Global.g_LocalEvents.addEventListener("SOUL_EQUIP_CHANGED",update);
      }
      
      override public function destroy() : void
      {
         super.destroy();
         Global.g_LocalEvents.removeEventListener("SOUL_EQUIP_CHANGED",update);
      }
      
      private function updateFinalAttr(param1:SoulSlotData) : void
      {
         var _loc6_:SoulLevelXmlData = null;
         var _loc4_:int = 0;
         var _loc13_:* = null;
         var _loc3_:int = 0;
         var _loc10_:int = 0;
         var _loc9_:F_GridQuick = null;
         var _loc14_:SkillData = null;
         var _loc5_:BeastXmlData = null;
         if(param1.ball.soulBallLv > 100 || param1.ball.soulBallLv < 1)
         {
            param1.ball.soulBallLv = 100;
         }
         SoulAttrCalculater.getInstance().calcAttr(param1.ball);
         var _loc12_:int = int(param1.ball.soulBallLv);
         if(_loc12_ == 100)
         {
            _loc6_ = SoulModel.getInstance().getLevelKeyBox().getValue(100);
         }
         else
         {
            _loc6_ = SoulModel.getInstance().getLevelKeyBox().getValue(param1.ball.soulBallLv + 1);
         }
         var _loc15_:String = "";
         var _loc7_:SoulSlotXmlData = SoulModel.getInstance().getAttrKeyBox().getValue(param1.itemId);
         var _loc8_:int = int(SoulModel.getInstance().travelerExp(param1.ball,_loc6_.exp));
         if(param1.ball.soulRebirth > 0)
         {
            _loc8_ = int(SoulModel.getInstance().travelerExp(param1.ball,_loc6_.rebirthExp));
         }
         m_soulLevel.text = param1.ball.soulBallLv.toString();
         if(param1.ball.soulBallLv < 100)
         {
            m_expText.text = param1.ball.soulBallExp.toString() + "/" + _loc8_;
         }
         else
         {
            m_expText.text = "满级";
         }
         _loc4_ = 0;
         while(_loc4_ <= 7)
         {
            m_attrVect[_loc4_].text = String(SoulAttrCalculater.getInstance().getFinalAttr(_loc4_));
            _loc4_++;
         }
         _loc3_ = 0;
         while(_loc3_ < m_equipVect.length)
         {
            _loc10_ = int(SoulAttrCalculater.getInstance().getEquipAttr(_loc3_));
            if(_loc10_ != 0)
            {
               m_equipVect[_loc3_].text = "( +" + String(_loc10_) + " )";
            }
            else
            {
               m_equipVect[_loc3_].text = "";
            }
            _loc3_++;
         }
         var _loc11_:Array = param1.ball.soulBallSkillArr;
         _loc4_ = 1;
         while(_loc4_ <= 6)
         {
            _loc9_ = m_vecSkill[_loc4_ - 1];
            if(m_vecSkill.length < _loc4_)
            {
               _loc9_.removeIcon();
            }
            else if(int(_loc11_[_loc4_]) % 10 != 0)
            {
               _loc14_ = GameData.g_skillAll.getSkill(_loc11_[_loc4_]);
               if(NewOrbmentControl.getInstance().getIfAwakeSkillById(_loc14_.id))
               {
                  _loc14_.quality = 4;
               }
               _loc9_.addOrUpdateIcon(_loc14_);
            }
            else
            {
               _loc9_.addOrUpdateIcon(null);
            }
            if(_loc4_ == 5)
            {
               _loc9_.visible = SoulSkillControl.getInstance().checkShowHSkill(SoulModel.getInstance().curShowSoul);
               if(SoulSkillControl.getInstance().checkSoulIsGhost(SoulModel.getInstance().curShowSoul))
               {
                  _loc9_.setGridText("H");
               }
               else if(SoulSkillControl.getInstance().checkPeerlessBall(param1.ball))
               {
                  _loc9_.setGridText("F");
               }
               else
               {
                  _loc9_.setGridText("N");
               }
            }
            else if(_loc4_ == 6)
            {
               if(param1.ball.beastId > 0)
               {
                  _loc5_ = SoulModel.getInstance().getBeastBase().getValue(param1.ball.beastId);
                  if(_loc5_)
                  {
                     _loc14_ = GameData.g_skillAll.getSkill(_loc5_.skillId);
                     _loc9_.addOrUpdateIcon(_loc14_);
                  }
               }
               else
               {
                  _loc9_.addOrUpdateIcon(null);
               }
            }
            _loc4_++;
         }
         var _loc2_:int = param1.ball.soulBallExp * 100 / _loc8_;
         m_weaponKind.text = param1.ball.soulBallWeapon;
         m_mcWeaponKind.bitmapData = Global.g_ResourcesManager.getResForBitmap("SJ_Soul_Weapon_Class_" + _loc7_.weaponType);
         m_mcWeaponKind.x = m_weaponKind.x + m_weaponKind.textField.textWidth + 10;
         m_expBar.gotoAndStop(_loc2_);
         m_qualityIcon.getBitmapDataByStr(constCFG.getQualityIcon(param1.ball));
         m_attrGraphics.updateAttr(SoulAttrCalculater.getInstance().finalAttrArr,SoulAttrCalculater.getInstance().equipAttrArr,SoulAttrCalculater.getInstance().maxAttrArr,param1.ball.soulBallLv);
         m_txtScore.text = MentalMethodControl.getInstance().getMentalMehtodScore();
      }
      
      private function onLevelUpClick(param1:MouseEvent) : void
      {
         if(RoomControl.getInstance().isInRoom)
         {
            PromptControl.getInstance().autoDestroyText("房间中不能使用GP升级功能");
            return;
         }
         if(!GPControl.getInstance().IAmGP)
         {
            Global.g_LocalEvents.dispatchEvent(new VipEvent("TO_BECOME_GP_EVENT"));
            return;
         }
         DataSoulPalace.getInstance().openLevelUp(SoulModel.getInstance().getCurSoulId());
         ModuleManager.getInstance().openPanel(StaticModule.name_SoulPalace);
         SoulControl.getInstance().closePanel();
      }
      
      private function onDetailClick(param1:MouseEvent) : void
      {
         SoulDetailAttrControl.getInstance().openPanel();
      }
   }
}

