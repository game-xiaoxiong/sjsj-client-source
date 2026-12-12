package func.sportGameThird.ui.subPage
{
   import flash.display.MovieClip;
   import ui.commonComponent.CommonWindow;
   import uiComponent.text.F_label;
   
   public class SportGameHeroRankItem extends CommonWindow
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_txtName:F_label;
      
      private var m_txtRank:F_label;
      
      private var m_txtGet:F_label;
      
      private var m_mcRank:MovieClip;
      
      public function SportGameHeroRankItem(param1:MovieClip, param2:*)
      {
         super();
         m_content = param1;
         m_index = param2;
         initUI();
      }
      
      private function initUI() : void
      {
         m_txtName = new F_label(m_content["fla_txtName"]);
         m_txtName.bold = true;
         m_txtRank = new F_label(m_content["fla_txtRank"]);
         m_txtRank.bold = true;
         m_txtGet = new F_label(m_content["fla_txtGet"]);
         m_txtGet.bold = true;
         m_mcRank = m_content["fla_mcRank"];
         if(m_index < 4)
         {
            m_mcRank.gotoAndStop(m_index);
            m_mcRank.visible = true;
            m_txtRank.text = 0;
            m_txtRank.visible = false;
         }
         else
         {
            m_mcRank.gotoAndStop(1);
            m_mcRank.visible = false;
            m_txtRank.text = m_index;
            m_txtRank.visible = true;
         }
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
            m_txtRank.text = m_index;
            m_txtName.text = param1[1];
            m_txtGet.text = param1[2];
            m_content.visible = true;
         }
         else
         {
            m_content.visible = false;
         }
      }
   }
}

