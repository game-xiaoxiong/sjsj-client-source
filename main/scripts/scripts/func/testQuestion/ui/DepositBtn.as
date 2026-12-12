package func.testQuestion.ui
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.text.TextField;
   
   public class DepositBtn
   {
      
      private var _m_goldText:TextField;
      
      private var _m_selectBtn:SimpleButton;
      
      private var _m_content:MovieClip;
      
      private var _m_goldNum:int;
      
      public function DepositBtn(param1:MovieClip)
      {
         super();
         m_content = param1;
         m_goldText = m_content["fla_textGold"];
         m_selectBtn = m_content["fla_btnConfirm"];
         m_selectBtn.enabled = false;
         init();
      }
      
      public function get m_goldText() : TextField
      {
         return _m_goldText;
      }
      
      public function set m_goldText(param1:TextField) : void
      {
         _m_goldText = param1;
      }
      
      public function get m_selectBtn() : SimpleButton
      {
         return _m_selectBtn;
      }
      
      public function set m_selectBtn(param1:SimpleButton) : void
      {
         _m_selectBtn = param1;
      }
      
      public function get m_content() : MovieClip
      {
         return _m_content;
      }
      
      public function set m_content(param1:MovieClip) : void
      {
         _m_content = param1;
      }
      
      public function get m_goldNum() : int
      {
         return _m_goldNum;
      }
      
      public function set m_goldNum(param1:int) : void
      {
         _m_goldNum = param1;
         this.m_goldText.text = m_goldNum.toString();
      }
      
      private function init() : void
      {
         m_goldText.mouseEnabled = false;
      }
   }
}

