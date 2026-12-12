package ui.mainUI.activityTip
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import uiComponent.text.F_label;
   
   public class ActivityOneTip
   {
      
      private var m_mcHint:MovieClip;
      
      private var m_txtHint:F_label;
      
      private var m_activityItems:Vector.<ActivityItem>;
      
      private var m_curItem:ActivityItem;
      
      public function ActivityOneTip()
      {
         super();
      }
      
      public function set mcHint(param1:MovieClip) : void
      {
         if(m_mcHint == null)
         {
            m_mcHint = param1;
            m_txtHint = new F_label(m_mcHint["fla_textTime"] as TextField);
            m_mcHint.buttonMode = true;
            m_mcHint.addEventListener("click",onClick);
         }
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         if(m_curItem)
         {
            m_curItem.openCallback();
         }
      }
      
      public function pushItem(param1:ActivityItem) : void
      {
         if(!m_activityItems)
         {
            m_activityItems = new Vector.<ActivityItem>();
         }
         m_activityItems.push(param1);
      }
      
      public function checkOnce() : void
      {
         var _loc1_:int = 0;
         var _loc2_:ActivityItem = null;
         if(!m_mcHint || !m_activityItems)
         {
            return;
         }
         _loc1_ = 0;
         while(_loc1_ < m_activityItems.length)
         {
            _loc2_ = m_activityItems[_loc1_];
            if(_loc2_.checkCallback())
            {
               selectItem(_loc2_);
               return;
            }
            _loc1_++;
         }
         selectItem(null);
      }
      
      private function selectItem(param1:ActivityItem) : void
      {
         if(m_curItem == param1)
         {
            return;
         }
         if(param1)
         {
            m_mcHint.visible = true;
            m_curItem = param1;
            m_txtHint.text = param1.showMsg + "";
         }
         else
         {
            m_mcHint.visible = false;
            m_curItem = null;
         }
      }
   }
}

