package func.barracks.ui
{
   import data.GameData;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import func.barracks.data.BarracksPlayerData;
   import render.role.PlayerFashion;
   import uiComponent.text.F_playerName;
   
   public class BarracksTopMember
   {
      
      private var m_content:MovieClip;
      
      private var m_title:MovieClip;
      
      private var m_name:F_playerName;
      
      private var m_avatar:MovieClip;
      
      private var m_fashion:PlayerFashion;
      
      public function BarracksTopMember(param1:MovieClip)
      {
         super();
         m_content = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         m_avatar = m_content["fla_mcIconHolder"]["fla_mcPlayerHeadHolder"] as MovieClip;
         m_fashion = new PlayerFashion();
         m_fashion.setNationIconVisible(false);
         m_avatar.addChild(m_fashion);
         m_title = m_content["fla_mcTitle"] as MovieClip;
         m_title.gotoAndStop(1);
         m_name = new F_playerName(m_content["fla_textPlayerName"] as TextField);
      }
      
      public function setdata(param1:BarracksPlayerData) : void
      {
         if(param1 == null || param1.playerData == null)
         {
            m_title.gotoAndStop(1);
            m_fashion.reset(null);
            m_name.update(null);
            m_name.text = "虚位以待";
         }
         else
         {
            m_title.gotoAndStop(2);
            if(param1.playerData.id == GameData.me.id)
            {
               m_fashion.reset(GameData.me);
            }
            else
            {
               m_fashion.reset(param1.playerData);
            }
            m_name.update(param1.playerData);
         }
      }
   }
}

