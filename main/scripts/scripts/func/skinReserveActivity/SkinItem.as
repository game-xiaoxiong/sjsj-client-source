package func.skinReserveActivity
{
   import flash.display.MovieClip;
   import uiComponent.text.F_label;
   
   public class SkinItem
   {
      
      private var m_txtNum:F_label;
      
      private var m_tage0:MovieClip;
      
      private var m_tage1:MovieClip;
      
      private var m_mcView:MovieClip;
      
      private var m_iIndex:int;
      
      public function SkinItem(param1:MovieClip, param2:int)
      {
         super();
         m_mcView = param1;
         m_iIndex = param2;
         initView();
      }
      
      private function initView() : void
      {
         m_txtNum = new F_label(m_mcView["fla_txtNum"]);
         m_txtNum.text = SkinReserveControl.getInstance.getTaskXMLStr(m_iIndex,"OrderNumber");
         m_tage0 = m_mcView["fla_mctage0"];
         m_tage0.gotoAndStop(1);
         m_tage1 = m_mcView["fla_mctage1"];
         m_tage1.gotoAndStop(1);
         update(m_iIndex);
      }
      
      public function update(param1:int) : void
      {
         var _loc2_:int = int(SkinReserveControl.getInstance.getTaskXMLStr(param1,"OrderNumber"));
         if(SkinReserveControl.getInstance.m_bookNum > _loc2_)
         {
            m_tage0.gotoAndStop(2);
            m_tage1.gotoAndStop(2);
         }
      }
      
      public function hide() : void
      {
         m_tage0.visible = false;
         m_tage1.visible = false;
      }
   }
}

