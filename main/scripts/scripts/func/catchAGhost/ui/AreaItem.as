package func.catchAGhost.ui
{
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.catchAGhost.CatchAGhostControl;
   import func.catchAGhost.data.AreaConfigData;
   import func.catchAGhost.data.AreaConfigDataItem;
   import ui.commonComponent.CommonSubUI;
   import uiComponent.movieClip.F_itemType;
   import uiComponent.text.F_label;
   import wx.core.UIComponent;
   
   public class AreaItem extends CommonSubUI
   {
      
      private var m_txtConsume:F_label;
      
      private var m_btn:MovieClip;
      
      private var m_selected:Boolean;
      
      private var m_mcType:F_itemType;
      
      private var m_btnCatch:SimpleButton;
      
      private var m_bgIndex:int;
      
      public function AreaItem(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
         m_bgIndex = param3;
         m_mcType = new F_itemType(m_content["fla_mcType"],false,true);
         m_mcType.setType(30208);
         m_txtConsume = new F_label(m_content["fla_txtConsume"]);
         m_btn = m_content["fla_btn"];
         m_btn.gotoAndStop(param3);
         (m_content as MovieClip).buttonMode = true;
         m_content.addEventListener("click",onMouseClick);
         m_btnCatch = m_content["fla_btnCatch"];
         m_btnCatch.addEventListener("click",onEnterArea);
         abs_update();
      }
      
      public function get selected() : Boolean
      {
         return m_selected;
      }
      
      public function set selected(param1:Boolean) : void
      {
         m_selected = param1;
      }
      
      protected function onMouseClick(param1:MouseEvent) : void
      {
         CatchAGhostControl.getInstance().funcData.curArea = m_uiIndex;
         CatchAGhostControl.getInstance().updateExchangeItem();
      }
      
      private function onEnterArea(param1:MouseEvent) : void
      {
         CatchAGhostControl.getInstance().requestEnterArea(m_bgIndex);
      }
      
      override public function abs_update() : void
      {
         super.abs_update();
         var _loc1_:AreaConfigDataItem = AreaConfigData.getInstance().getItem(m_uiIndex);
         m_txtConsume.text = _loc1_.cost.toString();
      }
   }
}

