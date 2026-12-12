package ui.loading.base
{
   import control.load.ResetBitmap;
   import control.room.RoomControl;
   import data.GameData;
   import data.PlayerData;
   import data.gp.GPData;
   import data.loading.LoadingSlotData;
   import data.propData.PropBaseData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotXmlData;
   import flash.display.MovieClip;
   import func.PKRace.PKRaceControl;
   import render.role.PlayerFashion;
   import uiComponent.F_displayPlugin;
   import uiComponent.grid.F_absGrid;
   import uiComponent.movieClip.F_soulFrame;
   import uiComponent.text.F_label;
   import uiComponent.text.F_playerName;
   import utils.ColorTool;
   
   public class LoadingPlayerSlot extends F_displayPlugin
   {
      
      private var m_slot:MovieClip;
      
      private var m_avatar:F_soulFrame;
      
      private var m_playerHolder:MovieClip;
      
      private var m_playerFashion:PlayerFashion;
      
      private var m_level:F_label;
      
      private var m_soulName:F_label;
      
      private var m_soulIcon:F_absGrid;
      
      private var m_playerName:F_playerName;
      
      private var m_vipIcon:ResetBitmap;
      
      private var m_vipIconHolder:MovieClip;
      
      private var m_playerNameBar:MovieClip;
      
      private var m_mcSoulName:MovieClip;
      
      private var m_warSoul:MovieClip;
      
      private var m_isLeft:Boolean;
      
      private var m_soulList:Vector.<PKWarSoulItem>;
      
      public function LoadingPlayerSlot(param1:MovieClip, param2:Boolean)
      {
         m_slot = param1;
         this.m_isLeft = param2;
         super(m_slot);
         initUI();
      }
      
      private function initUI() : void
      {
         var _loc1_:int = 0;
         m_avatar = new F_soulFrame(m_slot["fla_mcMySoulHolder"],this.m_isLeft);
         m_playerHolder = m_slot["fla_mcPlayerHolder"];
         m_playerFashion = new PlayerFashion();
         m_playerFashion.renderBackground(false);
         m_playerHolder.addChild(m_playerFashion);
         m_playerNameBar = m_slot["fla_mcPlayNameBar"];
         m_playerName = new F_playerName(m_playerNameBar["fla_textPlayerName"]);
         m_soulIcon = new F_absGrid(0,m_slot["fla_mcIcon"]);
         m_vipIcon = new ResetBitmap();
         m_vipIconHolder = m_playerNameBar["fla_mcVipIconHolder"];
         m_vipIconHolder.addChild(m_vipIcon);
         m_mcSoulName = m_slot["fla_mcSoulName"] as MovieClip;
         m_level = new F_label(m_slot["fla_mcSoulName"]["fla_textLevel"]);
         m_soulName = new F_label(m_slot["fla_mcSoulName"]["fla_textSoulName"]);
         m_warSoul = m_slot["fla_warSoul"] as MovieClip;
         m_soulList = new Vector.<PKWarSoulItem>();
         m_soulList.length = 4;
         _loc1_ = 1;
         while(_loc1_ <= 3)
         {
            m_soulList[_loc1_] = new PKWarSoulItem(m_warSoul["fla_mcSoulItem" + _loc1_],_loc1_);
            _loc1_++;
         }
      }
      
      public function setSoul(param1:Array) : void
      {
         var _loc2_:int = 0;
         m_warSoul.visible = false;
         if(param1 && param1.length > 0)
         {
            _loc2_ = 0;
            while(_loc2_ < param1.length)
            {
               m_soulList[_loc2_ + 1].setSoul(param1[_loc2_]);
               _loc2_++;
            }
            m_warSoul.visible = true;
         }
      }
      
      public function setNationIconVisible(param1:Boolean) : void
      {
         this.m_playerFashion.setNationIconVisible(param1);
      }
      
      public function setNationIconPosition(param1:Number, param2:Number) : void
      {
         this.m_playerFashion.setNationIconPosition(param1,param2);
      }
      
      public function update(param1:LoadingSlotData) : void
      {
         if(param1 == null)
         {
            return;
         }
         var _loc3_:SoulSlotXmlData = SoulModel.getInstance().getAttrKeyBox().getValue(param1.soulId);
         var _loc2_:PropBaseData = GameData.g_propList.getProp(param1.soulId);
         if(param1.soulId == 10014 && GameData.me.suitBodyId != 0)
         {
            _loc2_.superEvolutionType = GameData.me.suitBodyId;
         }
         m_avatar.resetSoul(param1.soulId,_loc2_.soulSkinItem);
         m_soulIcon.addOrUpdateIcon(_loc2_);
         m_soulName.text = _loc3_.name;
         if(param1.level == 0)
         {
            m_level.visible = false;
         }
         else
         {
            m_level.visible = true;
            m_level.text = param1.level.toString();
         }
         if(param1.playerData)
         {
            m_playerFashion.visible = true;
            m_vipIcon.visible = true;
            m_playerName.update(param1.playerData);
            m_playerFashion.reset(param1.playerData);
            m_vipIcon.getBitmapDataByStr(GPData.getInstance().getGPIcon(param1.playerData.vipLevel));
            if(!param1.playerData.IAmGP)
            {
               m_vipIcon.filters = ColorTool.FILTER_GREY_COLOR;
            }
            else
            {
               m_vipIcon.filters = null;
            }
            m_playerNameBar.visible = true;
            m_avatar.visible = false;
            showSoulList(param1.playerData);
         }
         else
         {
            m_vipIcon.visible = false;
            m_playerNameBar.visible = false;
            m_avatar.visible = true;
            m_playerFashion.visible = false;
            m_warSoul.visible = false;
         }
      }
      
      private function showSoulList(param1:PlayerData) : void
      {
         var _loc2_:Boolean = RoomControl.getInstance().checkInWheelRoom();
         m_warSoul.visible = _loc2_;
         m_mcSoulName.visible = !_loc2_;
         m_soulIcon.visible = !_loc2_;
         if(_loc2_)
         {
            if(param1.id == GameData.me.id)
            {
               PKRaceControl.getInstance().resetData();
               param1.wheelSoulList = GameData.me.wheelSoulList;
            }
            if(param1.wheelSoulList)
            {
               setSoul(param1.wheelSoulList);
            }
         }
      }
   }
}

