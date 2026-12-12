package func.hotBloodFight
{
   import ui.commonComponent.CommonWindow;
   import uiComponent.text.F_label;
   
   public class HotBloodFightAlert extends CommonWindow
   {
      
      private var m_txtNum:F_label;
      
      private var m_txtScore:F_label;
      
      private var m_num:int;
      
      private var m_score:int;
      
      public function HotBloodFightAlert()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_txtNum = new F_label(m_mainView["fla_txtNum"]);
         m_txtNum.text = "";
         m_txtScore = new F_label(m_mainView["fla_txtHurts"]);
         m_txtScore.text = "";
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "HotBloodFightPanel";
         mainViewClass = "SJ_HotBloodFight_Alert";
         exclusiveType = 2;
         hasMask = false;
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         update();
      }
      
      public function update() : void
      {
         if(!m_mainView)
         {
            return;
         }
         m_txtNum.text = "X " + m_num;
         m_txtScore.text = m_score;
      }
      
      public function setData(param1:int, param2:int) : void
      {
         m_num = param1;
         m_score = param2;
         this.update();
      }
   }
}

