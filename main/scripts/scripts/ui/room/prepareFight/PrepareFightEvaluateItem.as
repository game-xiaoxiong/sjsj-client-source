package ui.room.prepareFight
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import uiComponent.text.F_label;
   
   public class PrepareFightEvaluateItem
   {
      
      private var m_content:MovieClip;
      
      private var m_labelOrg:F_label;
      
      private var m_labelDst:F_label;
      
      private var m_mcEffect:MovieClip;
      
      private var m_index:int;
      
      private var m_isComplete:Boolean;
      
      private var m_maxTime:int;
      
      private var m_minTime:int;
      
      private var m_minSpeed:Number;
      
      private var m_dstValue:Number;
      
      private var m_orgValue:Number;
      
      private var m_nowValue:Number;
      
      private var m_nowSpeed:Number;
      
      private var m_nowTime:int;
      
      public function PrepareFightEvaluateItem(param1:MovieClip, param2:int, param3:Number, param4:int = 3000, param5:int = 1000)
      {
         super();
         m_content = param1;
         m_labelOrg = new F_label(param1["fla_txtOrg"] as TextField);
         m_labelDst = new F_label(param1["fla_txtDst"] as TextField);
         m_mcEffect = param1["fla_mcEffect"] as MovieClip;
         m_labelDst.bold = true;
         m_labelOrg.bold = true;
         m_index = param2;
         m_minSpeed = param3;
         m_maxTime = param4;
         m_minTime = param5;
      }
      
      public function get index() : int
      {
         return m_index;
      }
      
      public function reset(param1:int, param2:int) : void
      {
         m_orgValue = param1;
         m_dstValue = param2;
         m_content.visible = false;
         m_labelDst.text = "0";
         m_labelOrg.text = param1.toString();
         m_mcEffect.visible = false;
         m_isComplete = false;
         m_nowValue = 0;
         m_nowTime = 0;
         m_nowSpeed = m_dstValue / m_maxTime;
         if(m_nowSpeed < m_minSpeed)
         {
            m_nowSpeed = m_minSpeed;
         }
      }
      
      public function refresh(param1:int = 0) : void
      {
         if(m_nowValue == 0)
         {
            m_content.visible = true;
            if(m_index == 6 && m_dstValue < m_orgValue || m_index != 6 && m_dstValue > m_orgValue)
            {
               m_mcEffect.visible = true;
            }
         }
         m_nowValue += m_nowSpeed * param1;
         if(m_nowValue >= m_dstValue)
         {
            m_nowValue = m_dstValue;
            m_isComplete = true;
         }
         m_labelDst.text = int(m_nowValue).toString();
         m_nowTime += param1;
      }
      
      public function get complete() : Boolean
      {
         return m_isComplete && m_nowTime >= m_minTime;
      }
   }
}

