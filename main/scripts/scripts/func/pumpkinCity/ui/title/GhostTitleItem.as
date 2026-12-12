package func.pumpkinCity.ui.title
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import func.pumpkinCity.data.GhostLevelConfigDataItem;
   import uiComponent.text.F_label;
   
   public class GhostTitleItem
   {
      
      private var m_content:MovieClip;
      
      private var m_txtTitle:F_label;
      
      private var m_txtExploit:F_label;
      
      private var m_txtVoteNum:F_label;
      
      public function GhostTitleItem(param1:MovieClip)
      {
         super();
         m_content = param1;
         initName();
      }
      
      private function initName() : void
      {
         m_txtTitle = new F_label(m_content["fla_txtTitle"] as TextField);
         m_txtExploit = new F_label(m_content["fla_txtExploit"] as TextField);
         m_txtVoteNum = new F_label(m_content["fla_txtVoteNum"] as TextField);
         m_txtTitle.bold = true;
         m_txtExploit.bold = true;
         m_txtVoteNum.bold = true;
      }
      
      public function set data(param1:GhostLevelConfigDataItem) : void
      {
         if(!param1)
         {
            m_content.visible = false;
            return;
         }
         m_content.visible = true;
         m_txtTitle.text = param1.titleName;
         m_txtExploit.text = param1.exploitStart.toString();
         m_txtVoteNum.text = param1.voteNum.toString();
      }
   }
}

