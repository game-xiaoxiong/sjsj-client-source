package func.shootGame.ui
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   public class ShootGameRank
   {
      
      private var m_content:MovieClip;
      
      private var m_mcRankNum:TextField;
      
      private var m_mcRankName:TextField;
      
      private var m_mcRankscore:TextField;
      
      private var m_arr:Array;
      
      public function ShootGameRank(param1:MovieClip)
      {
         super();
         m_content = param1;
         initUI();
      }
      
      private function initUI() : void
      {
         m_mcRankNum = m_content["fla_mcRankNum"];
         m_mcRankNum.text = "";
         m_mcRankName = m_content["fla_mcRankName"];
         m_mcRankName.text = "";
         m_mcRankscore = m_content["fla_mcRankScore"];
         m_mcRankscore.text = "";
      }
      
      public function update(param1:Array, param2:int) : void
      {
         if(param1.length != 0)
         {
            m_mcRankNum.text = param2 + 1;
            m_mcRankName.text = param1[0];
            m_mcRankscore.text = param1[1];
            m_content.visible = true;
         }
         else
         {
            m_content.visible = false;
         }
      }
   }
}

