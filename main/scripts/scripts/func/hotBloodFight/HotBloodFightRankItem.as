package func.hotBloodFight
{
   import flash.display.MovieClip;
   import ui.commonComponent.CommonWindow;
   import uiComponent.text.F_label;
   
   public class HotBloodFightRankItem extends CommonWindow
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_txtName:F_label;
      
      private var m_txtRank:F_label;
      
      private var m_txtScore:F_label;
      
      private var m_mcRank:MovieClip;
      
      private var m_txtWinCount:F_label;
      
      public function HotBloodFightRankItem(param1:MovieClip, param2:*)
      {
         super();
         m_content = param1;
         m_index = param2;
         initUI();
      }
      
      private function initUI() : void
      {
         m_txtName = new F_label(m_content["fla_mcRankName"]);
         m_txtRank = new F_label(m_content["fla_mcRankNum"]);
         m_txtScore = new F_label(m_content["fla_mcRankCount"]);
         m_mcRank = m_content["fla_mcRank"];
         m_mcRank.gotoAndStop(1);
         m_txtWinCount = new F_label(m_content["fla_mcWinCount"]);
         m_content.visible = false;
      }
      
      public function update(param1:Array) : void
      {
         if(!m_content)
         {
            return;
         }
         if(param1)
         {
            m_txtRank.text = param1[0];
            m_txtName.text = param1[1];
            m_txtScore.text = param1[2];
            m_txtWinCount.text = param1[3];
            if(HotBloodFightControl.getInstance().m_curPage == 1)
            {
               if(m_index < 4)
               {
                  m_mcRank.gotoAndStop(m_index);
                  m_mcRank.visible = true;
               }
               else
               {
                  m_mcRank.visible = false;
               }
            }
            else
            {
               m_mcRank.gotoAndStop(1);
               m_mcRank.visible = false;
            }
            m_content.visible = true;
         }
         else
         {
            m_content.visible = false;
         }
      }
   }
}

