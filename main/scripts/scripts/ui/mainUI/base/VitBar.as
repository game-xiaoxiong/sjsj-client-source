package ui.mainUI.base
{
   import cfg.Global;
   import data.GameData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import uiComponent.F_displayPlugin;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   
   public class VitBar extends F_displayPlugin
   {
      
      private var m_view:MovieClip;
      
      private var m_text:F_label;
      
      private var m_tip:F_itemTip;
      
      public function VitBar(param1:MovieClip)
      {
         super(param1);
         m_view = param1;
         initUI();
      }
      
      protected function initUI() : void
      {
         m_tip = new F_itemTip(m_view);
         m_text = new F_label(m_view["fla_textVit"]);
         onVitChange();
         Global.g_LocalEvents.addEventListener("VIT_CHANGE",onVitChange);
      }
      
      private function onVitChange(param1:LocalEvent = null) : void
      {
         m_text.text = GameData.me.nowVit.toString();
         m_tip.tipContent = "当前活力值：" + GameData.me.nowVit;
      }
   }
}

