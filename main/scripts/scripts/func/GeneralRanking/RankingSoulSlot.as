package func.GeneralRanking
{
   import data.soul.SoulSlotData;
   import flash.display.MovieClip;
   import uiComponent.grid.F_absGrid;
   
   public class RankingSoulSlot
   {
      
      private var m_mcSeleted:MovieClip;
      
      private var m_content:MovieClip;
      
      private var m_mcSoul:F_absGrid;
      
      private var m_soulID:int;
      
      private var m_tage:int = 0;
      
      private var soulID:int;
      
      public function RankingSoulSlot(param1:MovieClip)
      {
         super();
         m_content = param1;
         initUI();
      }
      
      private function initUI() : void
      {
         m_mcSeleted = m_content["fla_mcGridSelectEff"];
         m_tage = 0;
         m_mcSoul = new F_absGrid(0,m_content["fla_mcSoul"]);
         m_mcSeleted.visible = false;
         m_mcSoul.funClcik = onClick;
      }
      
      private function onClick(param1:int, param2:int) : void
      {
         GeneralRankingControl.getInstance().m_selectTage = soulID;
         m_mcSeleted.visible = true;
         GeneralRankingControl.getInstance().upSelectdate();
      }
      
      public function upDate(param1:SoulSlotData) : void
      {
         if(!param1)
         {
            m_content.visible = false;
            return;
         }
         m_content.visible = true;
         soulID = param1.itemId;
         m_mcSoul.addOrUpdateIconByPropId(soulID);
         setSelect();
      }
      
      public function setSelect(param1:Boolean = false) : void
      {
         m_mcSeleted.visible = param1;
      }
      
      public function cleanSelect() : void
      {
         m_mcSeleted.visible = false;
         GeneralRankingControl.getInstance().m_selectTage = -1;
      }
   }
}

