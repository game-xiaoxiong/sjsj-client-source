package ui.room
{
   import cfg.Global;
   import control.RenderControl;
   import control.data.DataActionControl;
   import control.gp.GPControl;
   import control.load.ResetBitmap;
   import control.room.RoomControl;
   import control.room.RoomPlayerItemData;
   import data.DataChatMsg;
   import data.GameData;
   import data.PlayerData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import render.role.Player4Story;
   import render.role.PlayerFashionWithTalk;
   import ui.mainUI.CompeteLevelIcon;
   import uiComponent.text.F_playerName;
   import utils.ColorTool;
   
   public class ArenaPlayerItem
   {
      
      private var m_id:int;
      
      private var m_mcPlayer:MovieClip;
      
      private var m_mcAvatarHolder:MovieClip;
      
      private var m_fashion:PlayerFashionWithTalk;
      
      private var m_playerData:PlayerData;
      
      private var m_state:int;
      
      private var m_txtLevel:TextField;
      
      private var m_txtName:F_playerName;
      
      private var m_mcSoulHolder:MovieClip;
      
      private var m_mcGPIconHolder:MovieClip;
      
      private var m_GPIconBitmap:ResetBitmap;
      
      private var m_mcCompeteLevel:CompeteLevelIcon;
      
      private var m_playerData4Story:PlayerData;
      
      private var m_playerImage:Player4Story;
      
      public function ArenaPlayerItem(param1:MovieClip, param2:int)
      {
         super();
         if(!param1)
         {
            throw new Error("房间中给的player是空的");
         }
         this.m_id = param2;
         this.m_mcPlayer = param1;
         m_txtLevel = m_mcPlayer["fla_txtLevel"];
         m_mcAvatarHolder = m_mcPlayer["fla_mcHolder"] as MovieClip;
         m_fashion = new PlayerFashionWithTalk();
         m_fashion.setNationIconVisible(false);
         this.m_mcAvatarHolder["fla_mcRoleHolder"]["fla_mcPlayerHolder"].addChild(this.m_fashion);
         this.m_txtName = new F_playerName(param1["fla_txtName"]);
         this.m_txtName.text = "";
         m_mcSoulHolder = m_mcPlayer["fla_mcSoulHolder"];
         m_mcGPIconHolder = m_mcPlayer["fla_mcGPIconHolder"] as MovieClip;
         this.m_GPIconBitmap = new ResetBitmap();
         this.m_mcGPIconHolder.addChild(this.m_GPIconBitmap);
         m_mcCompeteLevel = new CompeteLevelIcon(m_mcPlayer["fla_mcBtnCompeteLevel"] as MovieClip);
      }
      
      private function updatePlayerSoul(param1:int, param2:int) : void
      {
         m_playerData4Story.actID = 1;
         m_playerData4Story.soulID = param1;
         m_playerData4Story.classID = param1;
         m_playerData4Story.level = param2;
         m_playerImage.reset(m_playerData4Story);
      }
      
      private function onMakePlayer(param1:int, param2:int) : void
      {
         m_playerData4Story = new PlayerData();
         m_playerData4Story.h = 0;
         m_playerData4Story.x = 0;
         m_playerData4Story.y = 0;
         m_playerData4Story.panelDir = m_id == 1 ? 1 : -1;
         m_playerData4Story.name = "";
         m_playerData4Story.actID = 1;
         m_playerData4Story.soulID = param1;
         m_playerData4Story.classID = m_playerData4Story.soulID;
         m_playerData4Story.level = param2;
         m_playerData4Story.HP = 99999;
         m_playerData4Story.maxHP = 99999;
         m_playerImage = new Player4Story(Global.g_ResourcesManager,DataActionControl.getInstance(),RenderControl.getInstance());
         m_playerImage.reset(m_playerData4Story);
         m_playerImage.showName = false;
      }
      
      private function reset() : void
      {
         if(this.m_playerData)
         {
            m_fashion.reset(this.m_playerData);
            m_fashion.setNationIconPosition(-58,-24);
            m_fashion.visible = true;
         }
         else
         {
            m_fashion.visible = false;
         }
      }
      
      public function refresh() : void
      {
         var _loc1_:RoomPlayerItemData = null;
         var _loc2_:PropBaseData = null;
         var _loc3_:RoomPlayerItemData = RoomControl.getInstance().stateData.getRoomPlayerByIndex(1);
         var _loc4_:RoomPlayerItemData = RoomControl.getInstance().stateData.getRoomPlayerByIndex(2);
         if(this.m_id == 1)
         {
            if(_loc3_ && _loc3_.state == 2)
            {
               _loc1_ = _loc3_;
            }
            else if(_loc4_ && _loc4_.state == 2)
            {
               _loc1_ = _loc4_;
            }
            else
            {
               _loc1_ = null;
            }
         }
         else if(_loc3_ && _loc3_.state != 2)
         {
            _loc1_ = _loc3_;
         }
         else if(_loc4_ && _loc4_.state != 2)
         {
            _loc1_ = _loc4_;
         }
         else
         {
            _loc1_ = null;
         }
         if(_loc1_)
         {
            this.m_playerData = _loc1_.playerData;
            this.m_state = _loc1_.state;
            this.m_txtName.update(this.m_playerData);
            this.m_txtName.showFrame = false;
            _loc2_ = GameData.g_propList.getProp(_loc1_.playerData.soulID);
            _loc2_.curHeapNum = int(_loc1_.playerData.level);
            _loc2_.soulBallLv = _loc1_.playerData.level;
            _loc2_.getDefaultSkill();
            if(m_playerImage == null)
            {
               onMakePlayer(_loc1_.playerData.soulID,_loc1_.playerData.level);
               m_playerImage.x += m_playerImage.width;
               m_playerImage.y += m_playerImage.height;
               m_mcSoulHolder.addChild(m_playerImage);
               RenderControl.getInstance().addItem(m_playerImage);
            }
            else
            {
               updatePlayerSoul(_loc1_.playerData.soulID,_loc1_.playerData.level);
            }
            m_playerImage.visible = true;
            m_txtLevel.text = "Lv." + _loc1_.playerData.level;
            m_mcGPIconHolder.visible = true;
            this.m_GPIconBitmap.getBitmapDataByStr(GPControl.getInstance().getGPIcon(_loc1_.playerData.vipLevel));
            if(!_loc1_.playerData.IAmGP)
            {
               this.m_GPIconBitmap.filters = ColorTool.FILTER_GREY_COLOR;
            }
            else
            {
               this.m_GPIconBitmap.filters = null;
            }
            m_mcCompeteLevel.resetPlayerData(_loc1_.playerData);
         }
         else
         {
            m_mcGPIconHolder.visible = false;
            this.m_playerData = null;
            this.m_state = 0;
            this.m_txtName.text = "";
            this.m_txtName.showFrame = false;
            if(m_playerImage && m_playerImage.parent)
            {
               m_playerImage.visible = false;
               m_playerImage.clear();
               m_playerImage.parent.removeChild(m_playerImage);
               m_playerImage = null;
            }
            m_txtLevel.text = "";
         }
         this.reset();
      }
      
      public function addPlayerChat(param1:int, param2:DataChatMsg) : void
      {
         if(this.m_playerData && this.m_playerData.id == param1)
         {
            if(this.m_fashion)
            {
               this.m_fashion.addTalk(param2,-110);
            }
         }
      }
   }
}

