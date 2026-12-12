package ui.profile.base
{
   import animation.ITween;
   import cfg.Global;
   import control.buff.AbsBuff;
   import control.buff.IBuff;
   import control.buff.IClientBuff;
   import control.compete.CompeteModule;
   import control.data.DataSoulAvatarControl;
   import control.load.ResetBitmap;
   import control.room.RoomControl;
   import data.GameData;
   import data.IroleData;
   import data.PlayerData;
   import data.RoleData;
   import data.loading.LoadingDataModel;
   import data.skill.SkillData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import data.soulAttrCalculater.SoulAttrCalculater;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import flash.utils.Dictionary;
   import func.PKRace.PKRaceControl;
   import net.protocol.orbment.Send;
   import newFunc.fairRace.FairRaceControl;
   import ui.base.UIFactory;
   import ui.profile.AMPcontroller;
   import ui.profile.PlayerAvater;
   import ui.profile.RoleBuffIcon;
   import ui.room.PKKing.PKKingControl;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   import utils.TextFieldUtil;
   import wx.core.UIComponent;
   
   public class AbsPKProfile extends UIComponent implements ITween
   {
      
      protected var m_HpMpView:AbsPKHpMp;
      
      protected var m_avatar:ResetBitmap;
      
      protected var m_acatarBezel:Bitmap;
      
      protected var m_nameText:TextField;
      
      protected var m_Hptext:TextField;
      
      protected var m_roleData:IroleData;
      
      protected var m_buffList:Array;
      
      protected var m_isMinus:Boolean;
      
      protected var m_align:int = 1;
      
      protected var m_mcCompeteCount:MovieClip;
      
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
      
      private var m_mcAnger:MovieClip;
      
      private var m_mcPKTraveler:AbsPKTraveler;
      
      private var m_mcPKPeerless:AbsPKPeerless;
      
      private var m_mcDan:MovieClip;
      
      private var m_shouldRefresh:Boolean;
      
      private var m_counter:int;
      
      public function AbsPKProfile(param1:Boolean)
      {
         m_isLeft = param1;
         super();
         mouseChildren = false;
         mouseEnabled = false;
      }
      
      override protected function createChildren() : void
      {
         super.createChildren();
         m_HpMpView = new AbsPKHpMp();
         m_acatarBezel = UIFactory.getBitmap("SJ_PKView_AvatarBezel");
         m_nameText = TextFieldUtil.getCenterTextField(16777215,13);
         m_Hptext = TextFieldUtil.getCenterTextField(16777215,18);
         this.m_avatar = new ResetBitmap();
         m_mcCompeteCount = Global.g_ResourcesManager.getResForDisObj("Fla_CompeteCount_mc") as MovieClip;
         m_mcCompeteCount.gotoAndStop(2);
         m_mcCompeteCount.y = 94;
         m_mcDan = Global.g_ResourcesManager.getResForDisObj("SJ_PKView_Dan") as MovieClip;
         m_mcDan.stop();
         m_mcDan.y = 70;
         if(m_isLeft)
         {
            m_mcDan.x = -300;
         }
         else
         {
            m_mcDan.x = 250;
         }
         m_mcAnger = Global.g_ResourcesManager.getResForDisObj("fla_ mcAnger") as MovieClip;
         m_mcAnger.stop();
         m_mcAnger.visible = false;
         if(this.m_isLeft)
         {
            this.m_mcOrbmentSkill = Global.g_ResourcesManager.getResForDisObj("Fla_OrbmentSkill_New_Mc") as MovieClip;
         }
         else
         {
            this.m_mcOrbmentSkill = Global.g_ResourcesManager.getResForDisObj("Fla_OrbmentSkill_New_Mc") as MovieClip;
         }
         this.m_textFightPoint = new F_label(this.m_mcOrbmentSkill["fla_textFightPoint"] as TextField);
         this.m_textFightPoint.text = "";
         this.m_textSkillName = new F_label(this.m_mcOrbmentSkill["fla_textSkillName"] as TextField);
         this.m_textSkillName.text = "";
         this.m_mcSkillNotAppear = this.m_mcOrbmentSkill["fla_mcSkillNotAppear"];
         m_skillGrid = new F_absGrid(0,m_mcOrbmentSkill["fla_mcSkillGrid"]);
         m_mcPKDescribe = m_mcOrbmentSkill["fla_mcPKDescribe"];
         m_textPKDescribe = new F_label(m_mcPKDescribe["fla_textPKDescribe"] as TextField);
         m_mcPKTraveler = new AbsPKTraveler(m_isLeft);
         m_mcPKPeerless = new AbsPKPeerless(m_isLeft);
         addElement(m_mcPKPeerless);
         addElement(m_HpMpView);
         addElement(m_acatarBezel);
         addElement(m_nameText);
         addElement(m_Hptext);
         addElement(m_mcAnger);
         addElement(m_avatar);
         addElement(m_mcCompeteCount);
         addElement(m_mcOrbmentSkill);
         addElement(m_mcPKTraveler);
         if(!PKKingControl.getInstance().IS_SHOW)
         {
            addElement(m_mcDan);
         }
         if(this.m_isLeft)
         {
            this.align = -1;
         }
      }
      
      override protected function updateDisplayList(param1:Number, param2:Number) : void
      {
         super.updateDisplayList(param1,param2);
         m_acatarBezel.x = (300 + m_acatarBezel.width / 2) * m_align - m_acatarBezel.width / 2;
         m_acatarBezel.y = 9;
         m_avatar.scaleX = m_align * -1;
         m_mcCompeteCount.scaleX = m_align * -1;
         m_mcPKTraveler.scaleX = m_align;
         m_mcPKTraveler.y = 62;
         m_mcPKPeerless.scaleX = m_align;
         m_mcPKPeerless.y = 23;
         if(m_align == 1)
         {
            m_textSkillName.x = 6;
            m_textFightPoint.x = 6;
            m_avatar.x = m_acatarBezel.x + 5 + 60;
            m_mcAnger.x = m_acatarBezel.x + 5 + 57 - 79;
            m_mcCompeteCount.x = m_acatarBezel.x + 104;
            m_mcOrbmentSkill.x = m_acatarBezel.x + 50;
            m_mcOrbmentSkill.y = 12;
            m_mcPKTraveler.x = m_acatarBezel.x - 282;
            m_mcPKPeerless.x = m_acatarBezel.x - 265;
            m_textPKDescribe.x = 0;
         }
         else
         {
            m_textSkillName.x = 21;
            m_textFightPoint.x = 21;
            m_avatar.x = m_acatarBezel.x + 5;
            m_mcAnger.x = m_acatarBezel.x + 5 - 22;
            m_mcCompeteCount.x = m_acatarBezel.x - 36;
            m_mcOrbmentSkill.x = m_acatarBezel.x - 76;
            m_mcOrbmentSkill.y = 12;
            this.m_mcPKDescribe.x = 230;
            m_mcPKTraveler.x = m_acatarBezel.x + 282 + m_acatarBezel.width;
            m_mcPKPeerless.x = m_acatarBezel.x + 265 + m_acatarBezel.width;
            m_textPKDescribe.x = 100;
         }
         m_avatar.y = m_acatarBezel.y + 10;
         m_mcAnger.y = m_acatarBezel.y + 10 - 95;
         m_nameText.y = 4;
         m_nameText.x = 258 * m_align;
         m_Hptext.y = 22;
         m_Hptext.x = 144 * m_align;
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
      
      public function updateShield(param1:Array) : void
      {
         if(this.m_HpMpView && m_roleData)
         {
            m_HpMpView.updateShield(param1[0],param1[1],param1[2],m_roleData.maxHP);
         }
      }
      
      public function update(param1:IroleData) : void
      {
         var _loc5_:* = null;
         var _loc2_:* = null;
         var _loc3_:PlayerData = null;
         var _loc7_:int = 0;
         var _loc6_:int = 0;
         var _loc4_:MovieClip = null;
         if(!param1)
         {
            return;
         }
         if(!m_roleData || m_roleData != param1)
         {
            this.m_roleData = param1;
            this.m_nameText.text = m_roleData.name;
            this.m_nameText.filters = ColorTool.BLACK_BORDER;
            if(param1 is PlayerData)
            {
               this.m_mcOrbmentSkill.visible = true;
               this.m_mcPKTraveler.visible = true;
               _loc3_ = param1 as PlayerData;
               if(_loc3_.IAmGP)
               {
                  this.m_nameText.htmlText = TextFieldUtil.getHtmlFont(m_roleData.name);
                  this.m_nameText.filters = TextFieldUtil.VipBorder;
               }
               this.m_mcPKPeerless.visible = _loc3_.m_curGMPSTate;
               this.updateFlag(_loc3_.country);
               if(RoomControl.getInstance().checkInWheelRoom())
               {
                  if(_loc3_.id == GameData.me.id)
                  {
                     _loc3_.wheelSoulList = PKRaceControl.getInstance().getWarSoulList();
                  }
                  if(m_align == 1)
                  {
                     PKRaceControl.getInstance().setRightWarSoulList(_loc3_.wheelSoulList);
                  }
                  else
                  {
                     PKRaceControl.getInstance().setLeftWarSoulList(_loc3_.wheelSoulList);
                  }
               }
               else if(RoomControl.getInstance().checkInRoomType(53))
               {
                  if(_loc3_.id == GameData.me.id)
                  {
                     _loc3_.fairRaceSoulList = FairRaceControl.getInstance().getFairRaceSoulList();
                  }
                  if(m_align == 1)
                  {
                     FairRaceControl.getInstance().setRightFairRaceSoulList(_loc3_.fairRaceSoulList,_loc3_.fairRaceSoulListState);
                  }
                  else
                  {
                     FairRaceControl.getInstance().setLeftFairRaceSoulList(_loc3_.fairRaceSoulList,_loc3_.fairRaceSoulListState);
                  }
               }
            }
            else
            {
               this.m_mcOrbmentSkill.visible = false;
               this.m_mcPKTraveler.visible = false;
               this.m_mcPKPeerless.visible = false;
               this.updateFlag(0);
               param1.MP = 100;
               param1.maxMP = 100;
               _loc7_ = int(LoadingDataModel.getInstance().getOtherSoulId());
            }
            this.m_isMinus = false;
         }
         else
         {
            this.m_isMinus = true;
         }
         if(m_roleData && m_roleData is PlayerData)
         {
            if(RoomControl.getInstance().checkInWheelRoom())
            {
               m_textPKDescribe.text = "胜率:" + (m_roleData as PlayerData).wheelWinRate / 100 + "%";
            }
            else if(RoomControl.getInstance().checkInRoomType(52))
            {
               m_textPKDescribe.text = "胜率:" + (m_roleData as PlayerData).beastWinRate / 100 + "%";
            }
            else if(RoomControl.getInstance().checkInRoomType(53))
            {
               m_textPKDescribe.text = "胜率:" + (m_roleData as PlayerData).fairWinRate / 100 + "%";
            }
            else
            {
               m_textPKDescribe.text = "决斗值:" + (m_roleData as PlayerData).pkKingValue;
            }
         }
         updateBuffs();
         updateImg();
         updateOrbment();
         updateTrave();
         updatePeerless();
         AMPcontroller.instance.updateAMP(m_roleData,m_mcAnger);
         m_Hptext.text = m_roleData.HP + "/" + m_roleData.maxHP;
         m_HpMpView.updateMpMode(m_roleData);
         m_HpMpView.updateHp(m_roleData.HP,m_roleData.maxHP,m_isMinus);
         m_HpMpView.updateMp(m_roleData.MP,m_roleData.maxMP);
         if(param1 as RoleData)
         {
            if(m_mcDan != null)
            {
               m_mcDan.visible = true;
               _loc6_ = int((param1 as RoleData).iDan);
               if(_loc6_ > 0)
               {
                  m_mcDan.gotoAndStop(_loc6_);
                  m_mcDan.visible = true;
                  if(m_mcDan.hasOwnProperty("fla_mcMovie"))
                  {
                     _loc4_ = m_mcDan["fla_mcMovie"];
                     if(_loc4_)
                     {
                        _loc4_.play();
                     }
                  }
               }
               else
               {
                  m_mcDan.visible = false;
                  if(m_mcDan.hasOwnProperty("fla_mcMovie"))
                  {
                     _loc4_ = m_mcDan["fla_mcMovie"];
                     if(_loc4_)
                     {
                        _loc4_.stop();
                     }
                  }
               }
            }
         }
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
         if(RoomControl.getInstance().checkInWheelRoom())
         {
            this.m_mcCompeteCount.visible = false;
            PKRaceControl.getInstance().showWarSoulPanel(true);
         }
         else
         {
            this.m_mcCompeteCount.visible = param1;
            PKRaceControl.getInstance().showWarSoulPanel(false);
            if(RoomControl.getInstance().checkInRoomType(53))
            {
               FairRaceControl.getInstance().showFairRaceSoulPanel(true);
            }
            else
            {
               FairRaceControl.getInstance().showFairRaceSoulPanel(false);
            }
         }
         this.m_mcPKDescribe.visible = param1;
      }
      
      public function setWarSoulIndex(param1:int) : void
      {
         if(this.m_roleData)
         {
            if(GameData.me.id == (this.m_roleData as PlayerData).id)
            {
               PKRaceControl.getInstance().mySoulIndex = param1;
            }
            (this.m_roleData as PlayerData).wheelSoulIndex = param1;
         }
      }
      
      public function setCompeteCount(param1:int) : void
      {
         if(param1 > 2)
         {
            param1 = 2;
         }
         if(param1 < 0)
         {
            param1 = 0;
         }
         this.m_mcCompeteCount.gotoAndStop(param1 + 1);
      }
      
      private function updateImg() : void
      {
         var _loc2_:String = null;
         var _loc1_:int = 0;
         var _loc3_:int = int((this.m_roleData as RoleData).skinItem);
         var _loc4_:int = int((this.m_roleData as RoleData).soulID);
         if(m_roleData is PlayerData)
         {
            _loc1_ = int(this.m_roleData.avatarResId);
            _loc2_ = DataSoulAvatarControl.getInstance().getBattleAvatar(_loc1_);
            if(_loc3_ > 0)
            {
               _loc2_ = DataSoulAvatarControl.getInstance().getBattleAvatar(_loc4_);
               _loc2_ = _loc2_ + "_" + _loc3_;
            }
         }
         else
         {
            _loc2_ = PlayerAvater.getSmallAvater(this.m_roleData);
         }
         if(this.m_avatar.resName != _loc2_)
         {
            this.m_avatar.getBitmapDataByStr(_loc2_);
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
         if(m_mcPKTraveler)
         {
            m_mcPKTraveler.refresh(param1);
         }
         if(m_HpMpView)
         {
            m_HpMpView.refresh(param1);
         }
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
                     _loc4_.x = 150 - (16 + 2) * _loc2_;
                  }
                  else
                  {
                     _loc4_.x = (165 - (16 + 2) * _loc2_) * m_align;
                  }
                  _loc4_.y = 5 + (16 + 2) * _loc3_;
                  addChild(_loc4_);
                  m_buffList.push(_loc4_);
                  _loc2_++;
               }
            }
         }
      }
      
      public function updateFlag(param1:int) : void
      {
      }
      
      public function setFlagVisible(param1:Boolean) : void
      {
         var _loc2_:PlayerData = null;
         m_flagVisible = false;
         if(m_flagVisible)
         {
            if(this.m_roleData is PlayerData)
            {
               _loc2_ = this.m_roleData as PlayerData;
               this.updateFlag(_loc2_.country);
            }
         }
      }
      
      public function setOrbmentSkill(param1:SkillData) : void
      {
         var _loc2_:int = 0;
         if(param1)
         {
            _loc2_ = FairRaceControl.getInstance().getTempOrbmentSkillId(this.m_roleData.id);
            if(_loc2_ > 0)
            {
               param1 = GameData.g_skillAll.getSkill(_loc2_);
            }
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
      
      private function updateTrave() : void
      {
         var _loc2_:SoulSlotData = null;
         var _loc1_:PlayerData = null;
         if(m_mcPKTraveler == null)
         {
            return;
         }
         if(m_roleData && m_roleData is PlayerData && GameData.g_id == m_roleData.id)
         {
            _loc2_ = SoulModel.getInstance().getSoul(GameData.me.slotID);
            m_mcPKTraveler.updateTraveler(m_roleData);
         }
         else if(m_roleData && m_roleData is PlayerData && GameData.g_id != m_roleData.id)
         {
            _loc1_ = m_roleData as PlayerData;
            m_mcPKTraveler.updateTraveler(m_roleData);
         }
      }
      
      public function updateRoleGMP(param1:PlayerData) : void
      {
         if(m_mcPKPeerless == null)
         {
            return;
         }
         this.m_mcPKPeerless.visible = param1.m_curGMPSTate;
         m_mcPKPeerless.updatePeerless(param1);
      }
      
      private function updatePeerless() : void
      {
         if(m_mcPKPeerless == null)
         {
            return;
         }
         if(m_roleData && m_roleData is PlayerData && GameData.g_id == m_roleData.id)
         {
            m_mcPKPeerless.updatePeerless(m_roleData);
         }
         else if(m_roleData && m_roleData is PlayerData && GameData.g_id != m_roleData.id)
         {
            m_mcPKPeerless.updatePeerless(m_roleData);
         }
      }
   }
}

