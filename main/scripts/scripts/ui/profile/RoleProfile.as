package ui.profile
{
   import animation.ITween;
   import cfg.Global;
   import cfg.staticCFG;
   import control.TweenControl;
   import control.buff.IBuff;
   import control.buff.IClientBuff;
   import control.data.DataSoulAvatarControl;
   import control.load.ResetBitmap;
   import control.room.RoomControl;
   import data.IroleData;
   import data.MonsterData;
   import data.PlayerData;
   import data.RoleData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotXmlData;
   import event.GameEvent;
   import event.LocalEvent;
   import flash.display.Bitmap;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.utils.Dictionary;
   import ui.base.UIFactory;
   import ui.movetostop.MoveToStopControll;
   import ui.options.OptionsControl;
   import utils.ColorTool;
   import utils.TextFieldUtil;
   
   public class RoleProfile extends Sprite implements ITween
   {
      
      private static const buffXInCity:int = 240;
      
      private static const buffYInCity:int = 16;
      
      private static const buffXInInstance:int = 240;
      
      private static const buffYInInstance:int = 0;
      
      private var m_nameText:TextField;
      
      private var m_levelText:TextField;
      
      private var m_HPMPView:MeHPMPView;
      
      private var m_roleImg:ResetBitmap;
      
      private var m_buffList:Array;
      
      private var m_roleData:IroleData;
      
      private var m_buttonMask:Bitmap;
      
      private var m_buffX:int = 240;
      
      private var m_buffY:int = 16;
      
      private var m_vipStatus:int = -1;
      
      private var m_ghostMode:Boolean;
      
      public var showPeerlessCtrl:Boolean = false;
      
      private var m_shouldRefresh:Boolean;
      
      private var m_counter:int;
      
      public function RoleProfile()
      {
         super();
         this.initBackground();
         Global.g_LocalEvents.addEventListener("updateTeamLeader",this.teamLeaderFlagHandler);
         Global.g_LocalEvents.addEventListener("StatusUpdate",this.updateVipStatus);
      }
      
      public function update(param1:IroleData) : void
      {
         var _loc4_:int = 0;
         var _loc3_:SoulSlotXmlData = null;
         if(!param1)
         {
            return;
         }
         if(RoomControl.getInstance().isShowAudience() && (param1 as PlayerData).siteType == 1)
         {
            this.visible = false;
         }
         else if(!MoveToStopControll.instance.isMoveToStopPass)
         {
            this.visible = true;
         }
         if(!this.m_roleData || this.m_roleData != param1)
         {
            this.m_roleData = param1;
            updateVipStatus();
         }
         this.m_levelText.text = "Lv." + this.m_roleData.level + "";
         var _loc2_:int = 0;
         if(this.m_roleData.isDead)
         {
            _loc2_ = 0;
         }
         else if(this.m_roleData.HP <= 0)
         {
            _loc2_ = 1;
         }
         else
         {
            _loc2_ = int(this.m_roleData.HP);
         }
         if(param1 && param1 is RoleData)
         {
            _loc4_ = int((param1 as RoleData).soulID);
            if(_loc4_ != 0)
            {
               _loc3_ = SoulModel.getInstance().getAttrKeyBox().getValue(_loc4_);
               this.m_HPMPView.superEvolutionType = (param1 as PlayerData).superEvolutionType;
               this.m_HPMPView.MpMode = _loc3_.mpMode;
            }
         }
         this.m_HPMPView.setHP(_loc2_,this.m_roleData.maxHP);
         this.m_HPMPView.setMP(this.m_roleData.MP,this.m_roleData.maxMP);
         if(showPeerlessCtrl)
         {
            this.m_HPMPView.setGMPVisable((param1 as PlayerData).m_curGMPSTate);
            if((param1 as PlayerData).m_curGMPSTate)
            {
               this.m_HPMPView.setGMP((param1 as PlayerData).curGMP,90);
            }
         }
         else
         {
            this.m_HPMPView.setGMPVisable(false);
         }
         updateImg();
         updateBuffs();
      }
      
      public function updateRoleGMP(param1:IroleData) : void
      {
         if(showPeerlessCtrl)
         {
            this.m_HPMPView.setGMPVisable((param1 as PlayerData).m_curGMPSTate);
            if((param1 as PlayerData).m_curGMPSTate)
            {
               this.m_HPMPView.setGMP((param1 as PlayerData).curGMP,90);
            }
         }
      }
      
      public function updateVipStatus(param1:Event = null) : void
      {
         var _loc2_:PlayerData = m_roleData as PlayerData;
         if(!_loc2_ || _loc2_.vipStatus == m_vipStatus)
         {
            return;
         }
         if(_loc2_.IAmGP)
         {
            this.m_nameText.htmlText = TextFieldUtil.getHtmlFont(this.m_roleData.name);
            this.m_nameText.filters = TextFieldUtil.VipBorder;
         }
         else
         {
            this.m_nameText.text = this.m_roleData.name;
            this.m_nameText.filters = ColorTool.BLACK_BORDER;
         }
      }
      
      public function getProfileID() : int
      {
         return m_roleData.id;
      }
      
      private function updateImg() : void
      {
         var _loc2_:String = null;
         if(!m_roleImg)
         {
            m_roleImg = new ResetBitmap();
         }
         var _loc1_:int = int(m_roleData.avatarResId);
         var _loc3_:int = int((this.m_roleData as RoleData).skinItem);
         var _loc4_:int = int((this.m_roleData as RoleData).soulID);
         if(_loc3_ > 0)
         {
            _loc2_ = DataSoulAvatarControl.getInstance().getBattleAvatar(_loc4_);
            _loc2_ = _loc2_ + "_" + _loc3_;
            m_roleImg.getBitmapDataByStr(_loc2_);
         }
         else
         {
            m_roleImg.getBitmapDataByStr(DataSoulAvatarControl.getInstance().getBattleAvatar(_loc1_));
         }
         m_roleImg.x = m_buttonMask.x + 5;
         m_roleImg.y = m_buttonMask.y + 10;
         if(m_roleImg.parent)
         {
            setChildIndex(m_roleImg,1);
         }
         else
         {
            addChildAt(m_roleImg,1);
         }
      }
      
      private function menuOptionsHandler(param1:MouseEvent) : void
      {
         if(m_roleData is MonsterData)
         {
            return;
         }
         param1.stopPropagation();
         OptionsControl.getInstance().showList(1,m_roleData);
      }
      
      public function updateBuffs() : void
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
         var _loc2_:RoleBuffIcon = null;
         clearBuffs();
         if(!m_roleData)
         {
            return;
         }
         if(!m_roleData.buffContainer)
         {
            this.setGhostMode(false);
            return;
         }
         var _loc6_:Dictionary = m_roleData.buffContainer.getAllBuff();
         if(!_loc6_)
         {
            this.setGhostMode(false);
            return;
         }
         m_buffList = [];
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc1_:int = 0;
         var _loc5_:Boolean = false;
         for each(var _loc7_:IBuff in _loc6_)
         {
            if(!(_loc7_ is IClientBuff) && _loc7_.data.type == 29)
            {
               _loc5_ = true;
            }
            if(!(_loc7_ is IClientBuff) && _loc7_.data.icon.length > 0)
            {
               _loc3_ = _loc4_ % 8;
               _loc1_ = _loc4_ / 8;
               _loc2_ = getRoleBuffIcon(_loc7_);
               if(_loc2_)
               {
                  _loc2_.x = this.m_buffX - (16 + 2) * _loc3_;
                  _loc2_.y = this.m_buffY - (16 + 2) * _loc1_;
                  addChild(_loc2_);
                  m_buffList.push(_loc2_);
                  _loc4_++;
               }
            }
         }
         this.setGhostMode(_loc5_);
      }
      
      private function setGhostMode(param1:Boolean) : void
      {
         if(this.m_ghostMode != param1)
         {
            this.m_ghostMode = param1;
            this.m_HPMPView.setGhostMode(param1);
            if(param1)
            {
               this.m_roleImg.filters = ColorTool.FILTER_GREY_COLOR;
            }
            else
            {
               this.m_roleImg.filters = null;
            }
            this.updateImg();
         }
      }
      
      private function getRoleBuffIcon(param1:IBuff) : RoleBuffIcon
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
      
      private function teamLeaderFlagHandler(param1:LocalEvent) : void
      {
         if(param1.Parameter == this.m_roleData.id)
         {
            this.addTeamLeaderFlag();
         }
         else
         {
            this.removeTeamLeaderFlag();
         }
      }
      
      private function addTeamLeaderFlag() : void
      {
      }
      
      private function removeTeamLeaderFlag() : void
      {
      }
      
      public function destroy() : void
      {
         this.clearBuffs();
         this.m_HPMPView.destroy();
         this.m_nameText = null;
         this.m_levelText = null;
         this.m_HPMPView = null;
         this.m_buffList = null;
         this.m_roleData = null;
      }
      
      private function updataHPView(param1:GameEvent) : void
      {
         if(m_HPMPView.visible == false)
         {
            this.m_buffX = 240;
            this.m_buffY = 16;
         }
         else
         {
            this.m_HPMPView.visible = true;
            this.m_buffX = 240;
            this.m_buffY = 0;
         }
         this.updateBuffs();
      }
      
      public function setHPView(param1:Boolean) : void
      {
         if(param1)
         {
            if(staticCFG.GameArea == 1)
            {
               this.m_HPMPView.visible = false;
            }
            else
            {
               this.m_HPMPView.visible = true;
            }
         }
         else
         {
            this.m_HPMPView.visible = false;
         }
      }
      
      private function initBackground() : void
      {
         m_buttonMask = UIFactory.getBitmap("SJ_PKView_AvatarBezel");
         m_buttonMask.x = 298;
         m_buttonMask.y = 23;
         m_nameText = TextFieldUtil.getCenterTextField(16777215,12);
         m_nameText.x = 330;
         m_nameText.y = 99;
         this.m_HPMPView = new MeHPMPView();
         this.m_levelText = UIFactory.mkTmpText(50,19,false);
         this.m_levelText.defaultTextFormat = m_nameText.defaultTextFormat;
         this.m_levelText.textColor = 10092288;
         this.m_levelText.filters = ColorTool.BLACK_BORDER;
         this.m_levelText.x = 340;
         this.m_levelText.y = 75;
         if(staticCFG.GameArea == 1)
         {
            this.m_HPMPView.visible = false;
         }
         else
         {
            this.m_HPMPView.visible = true;
         }
         Global.g_NetEvents.addEventListener("GAME_SCENETYPE_SUCCESS_CHANGE",this.updataHPView);
         addChild(this.m_HPMPView);
         addChild(this.m_buttonMask);
         addChild(this.m_nameText);
         addChild(this.m_levelText);
      }
      
      override public function set visible(param1:Boolean) : void
      {
         super.visible = param1;
         if(param1)
         {
            TweenControl.getInstance().addTween(this);
         }
         else
         {
            TweenControl.getInstance().removeTween(this);
         }
      }
      
      public function ShowMeHeadImg(param1:Boolean) : void
      {
         if(m_roleImg)
         {
            m_roleImg.visible = param1;
            this.m_levelText.visible = param1;
            this.m_buttonMask.visible = param1;
         }
      }
   }
}

