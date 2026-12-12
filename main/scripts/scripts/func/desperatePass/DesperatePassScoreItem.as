package func.desperatePass
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import uiComponent.text.F_label;
   
   public class DesperatePassScoreItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_playerName:F_label;
      
      private var m_damage:F_label;
      
      private var m_percent:F_label;
      
      private var m_killCount:F_label;
      
      private var m_mcRankId:MovieClip;
      
      public function DesperatePassScoreItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         initName();
      }
      
      private function initName() : void
      {
         m_playerName = new F_label(m_content["fla_txtPlayerName"] as TextField);
         m_damage = new F_label(m_content["fla_txtDamage"] as TextField);
         m_percent = new F_label(m_content["fla_txtPercent"] as TextField);
         m_killCount = new F_label(m_content["fla_txtKillCount"] as TextField);
         m_mcRankId = m_content["fla_mcRankId"];
         m_mcRankId.gotoAndStop(m_index);
      }
      
      public function setValue(param1:int, param2:int, param3:Number, param4:int, param5:String) : void
      {
         m_percent.text = "0%";
         if(param1 <= 0)
         {
            m_content.visible = false;
            return;
         }
         m_content.visible = true;
         m_playerName.text = param5;
         if(param2 <= 9999)
         {
            m_damage.text = param2.toString();
         }
         else
         {
            m_damage.text = int(param2 / 10000) + "万";
            if(param2.toString().length >= 9)
            {
               m_damage.text = (int(param2 / 10000 / 10000)).toFixed(2) + "亿";
            }
         }
         var _loc6_:Number = 100 * (param2 / param3);
         m_percent.text = int(_loc6_) + "%";
         m_killCount.text = param4;
      }
   }
}

