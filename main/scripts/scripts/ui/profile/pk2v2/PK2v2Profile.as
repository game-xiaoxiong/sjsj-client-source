package ui.profile.pk2v2
{
   import animation.ITween;
   import cfg.Global;
   import control.buff.AbsBuff;
   import control.buff.IBuff;
   import control.buff.IClientBuff;
   import control.compete.CompeteModule;
   import control.load.ResetBitmap;
   import data.GameData;
   import data.IroleData;
   import data.PlayerData;
   import data.loading.LoadingDataModel;
   import data.skill.SkillData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import data.soulAttrCalculater.SoulAttrCalculater;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.utils.Dictionary;
   import func.nation.UnitedNationsCFG;
   import net.protocol.orbment.Send;
   import ui.base.UIFactory;
   import ui.profile.AMPcontroller;
   import ui.profile.PlayerAvater;
   import ui.profile.RoleBuffIcon;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   import utils.TextFieldUtil;
   import wx.core.UIComponent;
   
   public class PK2v2Profile extends UIComponent implements ITween
   {
      
      protected var m_HpMpView:PK2v2HpMp;
      
      protected var m_avatar:ResetBitmap;
      
      protected var m_acatarBezel:Bitmap;
      
      protected var m_nameText:TextField;
      
      protected var m_Hptext:TextField;
      
      protected var m_roleData:IroleData;
      
      protected var m_buffList:Array;
      
      protected var m_isMinus:Boolean;
      
      protected var m_align:int = 1;
      
      protected var m_mcCompeteCount:MovieClip;
      
      private var m_countryFlag:MovieClip;
      
      private var m_countryFlagRight:MovieClip;
      
      private var m_nationIcon:ResetBitmap;
      
      private var m_flagVisible:Boolean = false;
      
      private var m_isLeft:Boolean;
      
      private var m_mcOrbmentSkill:MovieClip;
      
      private var m_mcSkillNotAppear:MovieClip;
      
      private var m_skillGrid:F_absGrid;
      
      private var m_textSkillName:F_label;
      
      private var m_textFightPoint:F_label;
      
      private var m_currentSlotData:SoulSlotData;
      
      private var m_hasShowOrbmentInfo:Boolean;
      
      private var m_mcPKDescribe:MovieClip;
      
      private var m_textPKDescribe:F_label;
      
      private var m_isBig:Boolean;
      
      private var m_mcAnger:MovieClip;
      
      private var m_txtCount:TextField;
      
      private var m_shouldRefresh:Boolean;
      
      private var m_counter:int;
      
      public function PK2v2Profile(param1:Boolean, param2:Boolean = true)
      {
         m_isLeft = param1;
         m_isBig = param2;
         super();
         mouseChildren = false;
         mouseEnabled = false;
      }
      
      override protected function createChildren() : void
      {
         var _loc1_:TextFormat = null;
         super.createChildren();
         m_HpMpView = new PK2v2HpMp(m_isBig);
         if(m_isBig)
         {
            m_acatarBezel = UIFactory.getBitmap("SJ_PKView_AvatarBezel_Big");
         }
         else
         {
            m_acatarBezel = UIFactory.getBitmap("SJ_PKView_AvatarBezel_Small");
         }
         m_nameText = TextFieldUtil.getCenterTextField(16777215,13);
         m_Hptext = TextFieldUtil.getCenterTextField(16777215,15);
         this.m_avatar = new ResetBitmap();
         m_nationIcon = new ResetBitmap();
         m_mcCompeteCount = Global.g_ResourcesManager.getResForDisObj("Fla_CompeteCount_mc_2v2") as MovieClip;
         m_mcCompeteCount.gotoAndStop(2);
         m_mcCompeteCount.y = 0;
         m_countryFlag = Global.g_ResourcesManager.getResForDisObj("Fla_CountryFlag_mc") as MovieClip;
         m_countryFlagRight = Global.g_ResourcesManager.getResForDisObj("Fla_CountryFlagRight_mc") as MovieClip;
         m_mcAnger = Global.g_ResourcesManager.getResForDisObj("fla_ mcAnger") as MovieClip;
         m_mcAnger.stop();
         m_countryFlag.gotoAndStop(1);
         m_countryFlag.visible = false;
         m_countryFlagRight.gotoAndStop(1);
         m_countryFlagRight.visible = false;
         if(this.m_isLeft)
         {
            this.m_mcOrbmentSkill = Global.g_ResourcesManager.getResForDisObj("Fla_OrbmentSkill_Left_Mc") as MovieClip;
         }
         else
         {
            this.m_mcOrbmentSkill = Global.g_ResourcesManager.getResForDisObj("Fla_OrbmentSkill_Right_Mc") as MovieClip;
         }
         this.m_textFightPoint = new F_label(this.m_mcOrbmentSkill["fla_textFightPoint"] as TextField);
         this.m_textSkillName = new F_label(this.m_mcOrbmentSkill["fla_textSkillName"] as TextField);
         this.m_mcSkillNotAppear = this.m_mcOrbmentSkill["fla_mcSkillNotAppear"];
         m_skillGrid = new F_absGrid(0,m_mcOrbmentSkill["fla_mcSkillGrid"]);
         m_mcPKDescribe = m_mcOrbmentSkill["fla_mcPKDescribe"];
         m_textPKDescribe = new F_label(m_mcPKDescribe["fla_textPKDescribe"] as TextField);
         addElement(m_HpMpView);
         addElement(m_acatarBezel);
         addElement(m_nameText);
         addElement(m_Hptext);
         addElement(m_mcAnger);
         addElement(m_avatar);
         if(m_isBig)
         {
            addElement(m_mcCompeteCount);
         }
         m_txtCount = TextFieldUtil.getCenterTextField(16711680,32);
         if(m_isBig)
         {
            _loc1_ = m_txtCount.defaultTextFormat;
            _loc1_.bold = true;
            m_txtCount.defaultTextFormat = _loc1_;
            addElement(m_txtCount);
            m_txtCount.y = -3;
         }
         if(this.m_isLeft)
         {
            m_txtCount.x = 20;
            this.align = -1;
         }
         else
         {
            m_txtCount.x = -20;
         }
      }
      
      override protected function updateDisplayList(param1:Number, param2:Number) : void
      {
         super.updateDisplayList(param1,param2);
         if(m_isBig)
         {
            m_acatarBezel.x = (260 + m_acatarBezel.width / 2) * m_align - m_acatarBezel.width / 2;
            m_acatarBezel.y = 11;
            m_avatar.scaleX = m_align * -1;
            PromptControl.getInstance().debugText("align:" + m_align);
            PromptControl.getInstance().debugText(m_acatarBezel.x + "," + m_acatarBezel.y);
            PromptControl.getInstance().debugText(this.x + "," + this.y);
         }
         else
         {
            m_acatarBezel.x = (188 + m_acatarBezel.width / 2) * m_align - m_acatarBezel.width / 2;
            m_acatarBezel.y = 6;
            m_avatar.scaleX = m_align * -1 * 48 / 70;
            m_avatar.scaleY = 0.6857142857142857;
         }
         m_mcCompeteCount.scaleX = m_align * -1;
         if(m_align == 1)
         {
            if(m_isBig)
            {
               m_avatar.x = m_acatarBezel.x + 5 + 60;
               m_mcAnger.x = 241;
            }
            else
            {
               m_avatar.x = m_acatarBezel.x + 5 + 40;
               m_mcAnger.x = 178;
               m_mcAnger.scaleX = 0.6;
               m_mcAnger.scaleY = 0.6;
            }
            m_mcCompeteCount.x = m_acatarBezel.x - 100;
            m_countryFlag.visible = false;
            m_countryFlagRight.visible = true;
            m_countryFlagRight.x = m_acatarBezel.x + 59;
            m_countryFlagRight.y = -3;
            m_nationIcon.x = m_acatarBezel.x + 59;
            m_nationIcon.y = -3;
            m_mcOrbmentSkill.x = m_acatarBezel.x + 63;
            m_mcOrbmentSkill.y = 45;
         }
         else
         {
            if(m_isBig)
            {
               m_mcAnger.x = -351;
            }
            else
            {
               m_mcAnger.x = -243;
               m_mcAnger.scaleX = 0.6;
               m_mcAnger.scaleY = 0.6;
            }
            m_avatar.x = m_acatarBezel.x + 5;
            m_mcCompeteCount.x = m_acatarBezel.x + 176;
            m_countryFlag.visible = true;
            m_countryFlagRight.visible = false;
            m_countryFlag.x = m_acatarBezel.x - 57;
            m_countryFlag.y = -3;
            m_nationIcon.x = m_acatarBezel.x - 43;
            m_nationIcon.y = -3;
            m_mcOrbmentSkill.x = m_acatarBezel.x - 90;
            m_mcOrbmentSkill.y = 45;
         }
         if(m_isBig)
         {
            m_avatar.y = m_acatarBezel.y + 10;
            m_mcAnger.y = m_acatarBezel.y + 10 - 96;
            m_nameText.y = 11;
            m_nameText.x = 225 * m_align;
            m_Hptext.y = 36;
            m_Hptext.x = 155 * m_align;
         }
         else
         {
            m_avatar.y = m_acatarBezel.y + 2;
            m_mcAnger.y = m_acatarBezel.y + 2 - 53;
            m_nameText.y = -10;
            m_nameText.x = 135 * m_align;
            m_Hptext.y = 13;
            m_Hptext.x = 121 * m_align;
         }
      }
      
      private function updateOrbmentInfo(param1:SoulSlotData, param2:Boolean = true) : void
      {
         var _loc3_:SkillData = null;
         if(!param1)
         {
            m_currentSlotData = null;
            this.m_mcOrbmentSkill.visible = false;
            return;
         }
         this.m_mcOrbmentSkill.visible = true;
         if(m_currentSlotData != param1)
         {
            m_currentSlotData = param1;
            if(m_currentSlotData.ball.hasGetOrbmentInfo)
            {
               SoulAttrCalculater.getInstance().calcAttr(m_currentSlotData.ball);
               this.m_textFightPoint.text = "战斗力:" + SoulAttrCalculater.getInstance().combat;
               _loc3_ = GameData.g_skillAll.getSkill(m_currentSlotData.ball.orbmentSkill);
               if(param2)
               {
                  this.setOrbmentSkill(_loc3_);
               }
               m_hasShowOrbmentInfo = true;
            }
            else
            {
               m_hasShowOrbmentInfo = false;
               if(m_roleData && m_roleData.id == GameData.g_id)
               {
                  Send.requestSoulOrbmentInfo(m_currentSlotData.slotId);
               }
            }
         }
         else if(!m_hasShowOrbmentInfo)
         {
            if(m_currentSlotData.ball.hasGetOrbmentInfo)
            {
               trace("刷新PK血量中玩家的星魂信息2");
               SoulAttrCalculater.getInstance().calcAttr(m_currentSlotData.ball);
               this.m_textFightPoint.text = "战斗力:" + SoulAttrCalculater.getInstance().combat;
               _loc3_ = GameData.g_skillAll.getSkill(m_currentSlotData.ball.orbmentSkill);
               if(param2)
               {
                  this.setOrbmentSkill(_loc3_);
               }
               m_hasShowOrbmentInfo = true;
            }
         }
         else
         {
            _loc3_ = GameData.g_skillAll.getSkill(m_currentSlotData.ball.orbmentSkill);
            if(param2)
            {
               this.setOrbmentSkill(_loc3_);
            }
         }
      }
      
      public function update(param1:IroleData, param2:Boolean = false) : void
      {
         var _loc5_:* = null;
         var _loc3_:* = null;
         var _loc4_:PlayerData = null;
         var _loc6_:int = 0;
         if(!param1)
         {
            return;
         }
         if(!m_roleData || m_roleData != param1)
         {
            this.m_roleData = param1;
            this.m_nameText.text = m_roleData.name;
            this.m_nameText.filters = ColorTool.BLACK_BORDER;
            if(param2)
            {
               if(param1.social == GameData.me.social)
               {
                  m_acatarBezel.filters = [new GlowFilter(65535,1,10,10,3)];
               }
               else
               {
                  m_acatarBezel.filters = [new GlowFilter(16711680,1,10,10,1.5)];
               }
            }
            if(param1 is PlayerData)
            {
               this.m_mcOrbmentSkill.visible = true;
               _loc4_ = param1 as PlayerData;
               if(_loc4_.IAmGP)
               {
                  this.m_nameText.htmlText = TextFieldUtil.getHtmlFont(m_roleData.name);
                  this.m_nameText.filters = TextFieldUtil.VipBorder;
               }
               this.updateFlag(_loc4_.country);
               m_nationIcon.visible = true;
               m_nationIcon.getBitmapDataByStr(UnitedNationsCFG.SMALL_ICON[_loc4_.country]);
            }
            else
            {
               this.m_mcOrbmentSkill.visible = false;
               this.updateFlag(0);
               param1.MP = 100;
               param1.maxMP = 100;
               _loc6_ = int(LoadingDataModel.getInstance().getOtherSoulId());
               if(_loc6_ != 0)
               {
                  m_nationIcon.getBitmapDataByStr(UnitedNationsCFG.SMALL_ICON[UnitedNationsCFG.getSoulCountry(_loc6_)]);
                  m_nationIcon.visible = true;
               }
               else
               {
                  m_nationIcon.visible = false;
               }
            }
            this.m_isMinus = false;
         }
         else
         {
            this.m_isMinus = true;
         }
         if(m_roleData && m_roleData is PlayerData)
         {
            m_textPKDescribe.text = "决斗值:" + (m_roleData as PlayerData).pkKingValue;
         }
         updateBuffs();
         updateImg();
         updateOrbment();
         AMPcontroller.instance.updateAMP(m_roleData,m_mcAnger);
         m_Hptext.text = m_roleData.HP + "/" + m_roleData.maxHP;
         m_HpMpView.updateMpMode(m_roleData);
         m_HpMpView.updateHp(m_roleData.HP,m_roleData.maxHP,m_isMinus);
         m_HpMpView.updateMp(m_roleData.MP,100);
      }
      
      private function updateOrbment() : void
      {
         var _loc2_:SoulSlotData = null;
         var _loc1_:PlayerData = null;
         if(m_roleData && m_roleData is PlayerData && GameData.g_id == m_roleData.id)
         {
            _loc2_ = SoulModel.getInstance().getSoul(GameData.me.slotID);
            this.updateOrbmentInfo(_loc2_);
         }
         else if(m_roleData && m_roleData is PlayerData && GameData.g_id != m_roleData.id)
         {
            _loc1_ = m_roleData as PlayerData;
            if(_loc1_.currentSlotData && _loc1_.currentSlotData.ball.hasGetOrbmentInfo)
            {
               this.updateOrbmentInfo(_loc1_.currentSlotData);
            }
            else if(CompeteModule.getInstance().setSlotInfo(this.m_roleData as PlayerData))
            {
               this.updateOrbmentInfo(_loc1_.currentSlotData);
            }
            else
            {
               CompeteModule.getInstance().requestPlayerInfo(this.m_roleData.id);
               this.updateOrbmentInfo(null);
            }
         }
         else
         {
            this.updateOrbmentInfo(null);
         }
      }
      
      public function setCompeteCountVisible(param1:Boolean) : void
      {
         this.m_mcCompeteCount.visible = param1;
         this.m_mcPKDescribe.visible = param1;
      }
      
      public function setCompeteCount(param1:int) : void
      {
         if(m_isLeft)
         {
            m_txtCount.text = "x" + param1;
         }
         else
         {
            m_txtCount.text = param1 + "x";
         }
         if(param1 > 5)
         {
            param1 = 5;
         }
         if(param1 < 0)
         {
            param1 = 0;
         }
         this.m_mcCompeteCount.gotoAndStop(param1 + 1);
      }
      
      private function updateImg() : void
      {
         var _loc1_:String = PlayerAvater.getSmallAvater(this.m_roleData);
         if(this.m_avatar.resName != _loc1_)
         {
            this.m_avatar.getBitmapDataByStr(_loc1_);
         }
      }
      
      private function set align(param1:int) : void
      {
         if(param1 == -1)
         {
            m_HpMpView.scaleX = -1;
            m_align = -1;
            invalidateDisplayList();
         }
      }
      
      private function getRoleBuffIcon(param1:AbsBuff) : RoleBuffIcon
      {
         if(!param1 || !param1.data)
         {
            return null;
         }
         if(param1.data.icon.length == 0)
         {
            return null;
         }
         return new RoleBuffIcon(param1.data);
      }
      
      private function clearBuffs() : void
      {
         var _loc1_:RoleBuffIcon = null;
         if(!m_buffList)
         {
            return;
         }
         for each(_loc1_ in m_buffList)
         {
            if(_loc1_.parent)
            {
               removeChild(_loc1_);
            }
            _loc1_.destroy();
         }
         m_buffList = null;
      }
      
      private function updateBuffs() : void
      {
         m_shouldRefresh = true;
      }
      
      public function refresh(param1:int) : void
      {
         m_counter += param1;
         if(m_counter < 500)
         {
            return;
         }
         m_counter -= 500;
         if(m_shouldRefresh)
         {
            m_shouldRefresh = false;
            updateBuffsPeriod();
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      private function updateBuffsPeriod() : void
      {
         var _loc6_:IBuff = null;
         var _loc4_:RoleBuffIcon = null;
         clearBuffs();
         if(!m_roleData.buffContainer)
         {
            return;
         }
         var _loc5_:Dictionary = m_roleData.buffContainer.getAllBuff();
         if(!_loc5_)
         {
            return;
         }
         m_buffList = [];
         var _loc2_:Number = 0;
         var _loc3_:Number = 0;
         var _loc1_:Boolean = false;
         for each(_loc6_ in _loc5_)
         {
            if(_loc6_ is AbsBuff && !(_loc6_ is IClientBuff) && _loc6_.data.icon.length > 0)
            {
               if(_loc2_ != 0 && _loc2_ % 8 == 0)
               {
                  _loc2_ = 0;
                  _loc3_++;
               }
               if(_loc6_ is AbsBuff)
               {
                  _loc4_ = getRoleBuffIcon(_loc6_ as AbsBuff);
               }
               if(_loc4_)
               {
                  if(m_align == 1)
                  {
                     if(m_isBig)
                     {
                        _loc4_.x = 300 - (16 + 2) * _loc2_;
                     }
                     else
                     {
                        _loc4_.x = 223 - (16 + 2) * _loc2_;
                     }
                  }
                  else if(m_isBig)
                  {
                     _loc4_.x = (315 - (16 + 2) * _loc2_) * m_align;
                  }
                  else
                  {
                     _loc4_.x = (238 - (16 + 2) * _loc2_) * m_align;
                  }
                  if(m_isBig)
                  {
                     _loc4_.y = 5 + (16 + 2) * _loc3_;
                  }
                  else
                  {
                     _loc4_.y = (16 + 2) * _loc3_;
                  }
                  addChild(_loc4_);
                  m_buffList.push(_loc4_);
                  _loc2_++;
               }
            }
         }
      }
      
      public function updateFlag(param1:int) : void
      {
         if(!this.m_flagVisible)
         {
            this.m_countryFlag.visible = false;
            this.m_countryFlagRight.visible = false;
            return;
         }
         if(param1 == 0)
         {
            this.m_countryFlag.gotoAndStop(1);
            this.m_countryFlag.visible = false;
            this.m_countryFlagRight.gotoAndStop(1);
            m_countryFlagRight.visible = false;
         }
         else
         {
            if(this.m_align != 1)
            {
               this.m_countryFlag.visible = true;
               m_countryFlagRight.visible = false;
            }
            else
            {
               this.m_countryFlag.visible = false;
               m_countryFlagRight.visible = true;
            }
            this.m_countryFlag.gotoAndStop(param1);
            this.m_countryFlagRight.gotoAndStop(param1);
         }
      }
      
      public function setFlagVisible(param1:Boolean) : void
      {
         var _loc2_:PlayerData = null;
         m_flagVisible = false;
         if(!m_flagVisible)
         {
            this.m_countryFlag.visible = false;
         }
         else if(this.m_roleData is PlayerData)
         {
            _loc2_ = this.m_roleData as PlayerData;
            this.updateFlag(_loc2_.country);
         }
      }
      
      public function setOrbmentSkill(param1:SkillData) : void
      {
         if(param1)
         {
            this.m_skillGrid.addOrUpdateIcon(param1);
            this.m_mcSkillNotAppear.visible = false;
            this.m_textSkillName.text = param1.name;
         }
         else
         {
            this.m_skillGrid.addOrUpdateIcon(null);
            if(this.m_roleData.id == GameData.g_id)
            {
               this.m_mcSkillNotAppear.visible = false;
               this.m_textSkillName.text = "星魂技能";
            }
            else
            {
               this.m_mcSkillNotAppear.visible = true;
               this.m_textSkillName.text = "未知";
            }
         }
      }
      
      public function setFightPoint(param1:int) : void
      {
         this.m_textFightPoint.text = "战斗力:" + param1.toString();
      }
      
      public function updateOtherOrbment(param1:PlayerData) : void
      {
         var _loc2_:SoulSlotData = null;
         if(this.m_roleData == param1)
         {
            _loc2_ = param1.currentSlotData;
            if(_loc2_ && _loc2_.ball.hasGetOrbmentInfo)
            {
               this.updateOrbmentInfo(_loc2_);
            }
         }
      }
      
      public function resetOrbmentInfo() : void
      {
         m_hasShowOrbmentInfo = false;
      }
   }
}

