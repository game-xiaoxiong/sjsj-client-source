package ui.room.PK2.loading
{
   import data.GameData;
   import data.PlayerData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import render.role.PlayerFashion;
   import uiComponent.ProgressBar.F_progressBar;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import uiComponent.text.F_playerName;
   
   public class PK2LoadingPlayerItem
   {
      
      private var m_content:MovieClip;
      
      private var m_textSoulLevel:F_label;
      
      private var m_textSoulName:F_label;
      
      private var m_mcIcon:F_absGrid;
      
      private var m_textPlayerName:F_playerName;
      
      private var m_mcProgressBar:F_progressBar;
      
      private var m_mcPlayerHolder:MovieClip;
      
      private var m_fashionShow:PlayerFashion;
      
      private var m_id:int;
      
      private var m_data:PlayerData;
      
      public function PK2LoadingPlayerItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_id = param2;
         initName();
      }
      
      private function initName() : void
      {
         m_textSoulLevel = new F_label(m_content["fla_textSoulLevel"] as TextField);
         m_textSoulName = new F_label(m_content["fla_textSoulName"] as TextField);
         m_mcIcon = new F_absGrid(m_id,m_content["fla_mcIcon"] as MovieClip);
         m_textPlayerName = new F_playerName(m_content["fla_textPlayerName"] as TextField);
         m_mcProgressBar = new F_progressBar(m_content["fla_mcProgressBar"] as MovieClip);
         m_mcPlayerHolder = m_content["fla_mcPlayerHolder"] as MovieClip;
         m_fashionShow = new PlayerFashion();
         m_fashionShow.renderBackground(false);
         m_mcPlayerHolder.addChild(m_fashionShow);
         m_fashionShow.setNationIconVisible(false);
         m_mcProgressBar.maxValue = 100;
         m_mcProgressBar.nowValue = 1;
         m_content.mouseEnabled = false;
         m_content.mouseChildren = false;
      }
      
      public function setPlayer(param1:PlayerData) : void
      {
         var _loc2_:PropBaseData = null;
         if(param1)
         {
            this.m_content.visible = true;
            m_data = param1;
            m_fashionShow.reset(param1);
            m_textPlayerName.update(param1);
            _loc2_ = GameData.g_propList.getProp(param1.soulID);
            m_mcIcon.addOrUpdateIcon(_loc2_);
            m_textSoulLevel.text = param1.level.toString();
            m_textSoulName.text = _loc2_.name;
         }
         else
         {
            this.m_content.visible = false;
            m_data = null;
         }
      }
      
      public function setPercent(param1:int) : void
      {
         m_mcProgressBar.nowValue = param1;
      }
      
      public function get playerData() : PlayerData
      {
         return this.m_data;
      }
   }
}

