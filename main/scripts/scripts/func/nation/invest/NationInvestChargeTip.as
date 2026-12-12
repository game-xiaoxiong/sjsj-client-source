package func.nation.invest
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import uiComponent.text.F_label;
   
   public class NationInvestChargeTip
   {
      
      private var m_content:MovieClip;
      
      private var m_txtNum:F_label;
      
      public function NationInvestChargeTip(param1:MovieClip)
      {
         super();
         m_content = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         m_txtNum = new F_label(m_content["fla_txtNum"] as TextField);
      }
      
      public function set num(param1:int) : void
      {
         m_txtNum.text = param1.toString();
      }
   }
}

