package func.hell.hellMission
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.hell.hellMap.HellMapControl;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   
   public class HellMissionRefreshButton
   {
      
      private var m_content:MovieClip;
      
      private var m_btnFree:F_button;
      
      private var m_btnNotFree:F_button;
      
      private var m_txtTimes:F_label;
      
      public function HellMissionRefreshButton(param1:MovieClip)
      {
         super();
         m_content = param1;
         initUI();
      }
      
      private function initUI() : void
      {
         m_btnFree = new F_button(m_content["fla_btnFree"] as SimpleButton);
         m_btnNotFree = new F_button(m_content["fla_btnRefresh"] as SimpleButton);
         m_txtTimes = new F_label(m_content["fla_txtCount"] as TextField);
         m_btnFree.addEventListener("click",onRefresh);
         m_btnNotFree.addEventListener("click",onRefresh);
      }
      
      private function onRefresh(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = param1.currentTarget == m_btnFree;
         HellMapControl.getInstance().tryRefresh(_loc2_);
      }
      
      public function set visible(param1:Boolean) : void
      {
         m_content.visible = param1;
         if(param1)
         {
            this.resetLeftTimes();
         }
      }
      
      public function resetLeftTimes() : void
      {
         var _loc1_:int = 3 - HellMapControl.getInstance().funcData.refreshedCount;
         if(_loc1_ > 0)
         {
            m_btnFree.visible = true;
            m_btnNotFree.visible = false;
            m_txtTimes.visible = true;
            m_txtTimes.text = "(" + _loc1_ + ")";
         }
         else
         {
            m_btnFree.visible = false;
            m_btnNotFree.visible = true;
            m_txtTimes.visible = false;
         }
      }
   }
}

