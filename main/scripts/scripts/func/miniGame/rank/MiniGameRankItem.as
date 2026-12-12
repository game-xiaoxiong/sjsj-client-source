package func.miniGame.rank
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import func.miniGame.MiniGameModule;
   import uiComponent.text.F_label;
   
   public class MiniGameRankItem
   {
      
      private var m_content:MovieClip;
      
      private var m_mcSelect:MovieClip;
      
      private var m_mcTopThree:MovieClip;
      
      private var m_txtRank:F_label;
      
      private var m_txtPlayerName:F_label;
      
      private var m_txtHighScore:F_label;
      
      private var m_txtCombo:F_label;
      
      public function MiniGameRankItem(param1:MovieClip)
      {
         super();
         m_content = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         m_mcSelect = m_content["fla_mcSelect"] as MovieClip;
         m_mcTopThree = m_content["fla_mcTopThree"] as MovieClip;
         m_mcTopThree.stop();
         m_txtRank = new F_label(m_content["fla_txtRank"] as TextField);
         m_txtPlayerName = new F_label(m_content["fla_txtPlayerName"] as TextField);
         m_txtHighScore = new F_label(m_content["fla_txtHighScore"] as TextField);
         m_txtCombo = new F_label(m_content["fla_txtCombo"] as TextField);
      }
      
      public function set data(param1:MiniGameRankData) : void
      {
         if(!param1)
         {
            m_content.visible = false;
            return;
         }
         m_content.visible = true;
         if(param1 == MiniGameModule.getInstance().myRank)
         {
            m_mcSelect.visible = false;
         }
         else
         {
            m_mcSelect.visible = true;
         }
         var _loc2_:int = param1.rank;
         if(_loc2_ <= 3)
         {
            m_mcTopThree.visible = true;
            m_mcTopThree.gotoAndStop(_loc2_);
            m_txtRank.visible = false;
         }
         else
         {
            m_mcTopThree.visible = false;
            m_txtRank.visible = true;
            m_txtRank.text = _loc2_.toString();
         }
         m_txtPlayerName.text = param1.name;
         m_txtHighScore.text = String(param1.score);
         m_txtCombo.text = String(param1.combo);
      }
   }
}

