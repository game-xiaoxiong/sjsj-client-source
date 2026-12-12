package control.pass
{
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import uiComponent.ProgressBar.F_expBar;
   import uiComponent.text.F_label;
   import utils.SWFUtils;
   
   public class GphoneDamageRankItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_playerName:F_label;
      
      private var m_damage:F_label;
      
      private var m_percent:F_label;
      
      private var m_expBar:F_expBar;
      
      public function GphoneDamageRankItem(param1:MovieClip, param2:int)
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
         switch(m_index - 1)
         {
            case 0:
               m_expBar = new F_expBar(Global.g_ResourcesManager.getResForBitmap("SJ_Instance_Damage_First"));
               break;
            case 1:
               m_expBar = new F_expBar(Global.g_ResourcesManager.getResForBitmap("SJ_Instance_Damage_Second"));
               break;
            case 2:
               m_expBar = new F_expBar(Global.g_ResourcesManager.getResForBitmap("SJ_Instance_Damage_Third"));
               break;
            default:
               m_expBar = new F_expBar(Global.g_ResourcesManager.getResForBitmap("SJ_Instance_Damage_Forth"));
         }
         SWFUtils.replaceDisplayObject(m_content["fla_mcHolder"],m_expBar);
      }
      
      public function setValue(param1:String, param2:int, param3:int) : void
      {
         m_playerName.text = param1;
         m_damage.text = param2.toString();
         var _loc4_:int = 100 * param2 / param3 + 0.5;
         m_percent.text = _loc4_ + "%";
         m_expBar.nowValue = _loc4_;
      }
   }
}

