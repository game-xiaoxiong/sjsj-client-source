package func.horoscope
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   
   public class Horoscopepanel3
   {
      
      private var m_content:MovieClip;
      
      private var m_btn1:SimpleButton;
      
      private var m_btn5:SimpleButton;
      
      private var m_txtNums1:TextField;
      
      private var m_txtNums5:TextField;
      
      public function Horoscopepanel3(param1:MovieClip)
      {
         super();
         m_content = param1;
         init();
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
      
      private function init() : void
      {
         m_btn1 = m_content["fla_btnBuyOne"];
         m_btn1.addEventListener("click",onCost1);
         m_btn5 = m_content["fla_btnBuyFive"];
         m_btn5.addEventListener("click",onCost5);
         m_txtNums1 = m_content["fla_txtHadBuyOne"];
         m_txtNums5 = m_content["fla_txtHadBuyFive"];
      }
      
      private function onCost1(param1:MouseEvent) : void
      {
         HoroscopeSend.requestSandGlassDisCount(1,1);
      }
      
      private function onCost5(param1:MouseEvent) : void
      {
         HoroscopeSend.requestSandGlassDisCount(2,1);
      }
      
      public function update() : void
      {
         m_txtNums1.text = "限购:" + HoroscopeControl.getInstance().m_discount1 + "/10";
         m_txtNums5.text = "限购:" + HoroscopeControl.getInstance().m_discount5 + "/1";
         if(HoroscopeControl.getInstance().m_discount1 >= 10)
         {
            m_btn1.enabled = false;
         }
         if(HoroscopeControl.getInstance().m_discount5 >= 1)
         {
            m_btn5.enabled = false;
         }
      }
   }
}

