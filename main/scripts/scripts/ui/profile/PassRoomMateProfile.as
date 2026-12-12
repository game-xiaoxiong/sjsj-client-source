package ui.profile
{
   import cfg.Global;
   import control.buff.AbsBuff;
   import control.buff.IBuff;
   import control.buff.IClientBuff;
   import control.data.DataSoulAvatarControl;
   import control.load.ResetBitmap;
   import control.room.RoomControl;
   import control.room.RoomPlayerItemData;
   import data.GameData;
   import data.IroleData;
   import data.PlayerData;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.utils.Dictionary;
   import ui.options.OptionsControl;
   import uiComponent.ProgressBar.F_expBar;
   import uiComponent.text.F_playerName;
   import utils.ColorTool;
   import utils.SWFUtils;
   
   public class PassRoomMateProfile extends Sprite
   {
      
      private var m_roleData:IroleData;
      
      private var m_content:MovieClip;
      
      private var m_textPlayerName:F_playerName;
      
      private var m_mcStar:MovieClip;
      
      private var m_hpBar:F_expBar;
      
      private var m_avatar:ResetBitmap;
      
      private var m_buffList:Array;
      
      private var m_ghostMode:Boolean;
      
      private var m_mcAnger:MovieClip;
      
      public function PassRoomMateProfile()
      {
         super();
         this.initName();
      }
      
      private function initName() : void
      {
         m_content = Global.g_ResourcesManager.getResForDisObj("SJ_PassRoomMate_Mc") as MovieClip;
         this.addChild(m_content);
         m_content.buttonMode = true;
         m_content.addEventListener("click",onClickContent);
         m_textPlayerName = new F_playerName(m_content["fla_textPlayerName"] as TextField);
         m_mcStar = m_content["fla_mcStar"] as MovieClip;
         var _loc1_:BitmapData = Global.g_ResourcesManager.getResForBitmap("SJ_PassRoomMate_HP_Bar");
         m_hpBar = new F_expBar(_loc1_);
         SWFUtils.replaceDisplayObject(m_content["fla_mcPlayerHPBar"],m_hpBar);
         m_avatar = new ResetBitmap();
         SWFUtils.replaceDisplayObject(m_content["fla_mcPlayerHolder"],m_avatar);
         m_mcAnger = m_content["fla_mcAnger"];
         m_mcAnger.stop();
         m_mcAnger.visible = false;
      }
      
      private function onClickContent(param1:MouseEvent) : void
      {
         OptionsControl.getInstance().showList(2,m_roleData as PlayerData);
      }
      
      public function update(param1:IroleData) : void
      {
         var _loc2_:PlayerData = null;
         var _loc3_:int = 0;
         if(!param1 || GameData.me.siteType == 1 && RoomControl.getInstance().isShowAudience())
         {
            this.visible = false;
            return;
         }
         this.visible = true;
         this.m_roleData = param1;
         this.updateImg();
         _loc2_ = param1 as PlayerData;
         if(_loc2_)
         {
            this.m_textPlayerName.update(_loc2_);
            _loc3_ = _loc2_.HP * 100 / _loc2_.maxHP;
            if(_loc3_ > 100)
            {
               _loc3_ = 100;
            }
            else if(_loc3_ < 0)
            {
               _loc3_ = 0;
            }
            m_hpBar.nowValue = _loc3_;
            this.updateBuffs();
            this.updateStar();
         }
         AMPcontroller.instance.updateAMP(m_roleData,m_mcAnger);
      }
      
      private function updateStar() : void
      {
         var _loc1_:RoomPlayerItemData = RoomControl.getInstance().stateData.getRoomPlayerById(this.m_roleData.id);
         if(_loc1_ && _loc1_.state == 2)
         {
            this.m_mcStar.visible = true;
         }
         else
         {
            this.m_mcStar.visible = false;
         }
      }
      
      public function getProfileID() : int
      {
         if(m_roleData)
         {
            return m_roleData.id;
         }
         return 0;
      }
      
      private function updateImg() : void
      {
         var _loc1_:int = int(m_roleData.avatarResId);
         var _loc2_:String = DataSoulAvatarControl.getInstance().getBattleAvatar(_loc1_);
         if(this.m_avatar.resName != _loc2_)
         {
            this.m_avatar.getBitmapDataByStr(_loc2_);
         }
         if(this.m_ghostMode)
         {
            this.m_avatar.filters = ColorTool.FILTER_GREY_COLOR;
         }
         else
         {
            this.m_avatar.filters = null;
         }
      }
      
      private function updateBuffs() : void
      {
         var _loc6_:IBuff = null;
         var _loc4_:RoleBuffIcon = null;
         clearBuffs();
         if(!m_roleData.buffContainer)
         {
            this.setGhostMode(false);
            return;
         }
         var _loc5_:Dictionary = m_roleData.buffContainer.getAllBuff();
         if(!_loc5_)
         {
            this.setGhostMode(false);
            return;
         }
         m_buffList = [];
         var _loc2_:Number = 0;
         var _loc3_:Number = 0;
         var _loc1_:Boolean = false;
         for each(_loc6_ in _loc5_)
         {
            if(_loc6_.data.type == 29)
            {
               _loc1_ = true;
            }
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
                  _loc4_.x = 76 + (16 + 2) * _loc2_;
                  _loc4_.y = 70 + (16 + 2) * _loc3_;
                  addChild(_loc4_);
                  m_buffList.push(_loc4_);
                  _loc2_++;
               }
            }
         }
         this.setGhostMode(_loc1_);
      }
      
      private function setGhostMode(param1:Boolean) : void
      {
         if(this.m_ghostMode != param1)
         {
            this.m_ghostMode = param1;
            this.updateImg();
            if(this.m_ghostMode)
            {
               this.m_hpBar.filters = ColorTool.FILTER_GREY_COLOR;
            }
            else
            {
               this.m_hpBar.filters = null;
            }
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
      
      public function destroy() : void
      {
      }
   }
}

