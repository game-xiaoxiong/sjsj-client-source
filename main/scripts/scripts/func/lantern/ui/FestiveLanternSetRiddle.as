package func.lantern.ui
{
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.lantern.FestiveLanternControl;
   import func.lantern.floatItem.FloatItemControl;
   import uiComponent.button.F_button;
   import uiComponent.checkBox.F_checkBoxGroup;
   import wx.core.UIComponent;
   
   public class FestiveLanternSetRiddle extends UIComponent
   {
      
      private var m_content:MovieClip;
      
      private var m_checkboxGroup:F_checkBoxGroup;
      
      private var m_btnSubmit:F_button;
      
      private var m_btnClose:F_button;
      
      public function FestiveLanternSetRiddle()
      {
         super();
         this.hasMask = true;
      }
      
      override protected function measure() : void
      {
         this.measuredHeight = m_content.height;
         this.measuredWidth = m_content.width;
      }
      
      override protected function createChildren() : void
      {
         var _loc1_:int = 0;
         m_content = Global.g_ResourcesManager.getResForDisObj("Fla_Lantern_SetRiddle_Mc") as MovieClip;
         this.addElementAt(m_content,0);
         m_checkboxGroup = new F_checkBoxGroup();
         _loc1_ = 1;
         while(_loc1_ <= 3)
         {
            m_checkboxGroup.pushCheckBoxMc(m_content["fla_checkBox" + _loc1_] as MovieClip);
            _loc1_++;
         }
         m_checkboxGroup.selectLimit = 1;
         m_btnSubmit = new F_button(m_content["fla_btnSubmit"] as SimpleButton);
         m_btnClose = new F_button(m_content["fla_btnClose"] as SimpleButton);
         this.updatePanel();
      }
      
      override public function show() : void
      {
         super.show();
         this.addAllListener();
      }
      
      override public function hide() : void
      {
         super.hide();
         this.removeAllListener();
      }
      
      private function addAllListener() : void
      {
         m_checkboxGroup.selectItem(int(Math.random() * 3) + 1);
         m_btnSubmit.addEventListener("click",onSubmit);
         m_btnClose.addEventListener("click",onClose);
      }
      
      private function removeAllListener() : void
      {
         m_btnSubmit.removeEventListener("click",onSubmit);
         m_btnClose.removeEventListener("click",onClose);
      }
      
      private function onSubmit(param1:MouseEvent) : void
      {
         var _loc2_:Array = m_checkboxGroup.getSelectedArr();
         if(_loc2_.length > 0)
         {
            FestiveLanternControl.getInstance().requestSetLantern(_loc2_[0]);
         }
      }
      
      private function onClose(param1:MouseEvent) : void
      {
         this.hide();
         FloatItemControl.getInstance().goOnMoving();
      }
      
      public function updatePanel() : void
      {
      }
   }
}

