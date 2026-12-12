package func.gradualOpen
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.load.ResetBitmap;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.newGuide.NewGuideControl;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   import wx.core.UIComponent;
   
   public class GradualPreOpen extends UIComponent
   {
      
      private const ITEM_NAMES:Array = ["","skill","barrier","advanture","tower","pk","handbook","orbment"];
      
      private var m_content:MovieClip;
      
      private var m_data:OneOpenItem;
      
      private var m_btnHide:F_button;
      
      private var m_btnShow:F_button;
      
      private var m_mcPreOpen:MovieClip;
      
      private var m_txtName:F_label;
      
      private var m_bitmapFunc:ResetBitmap;
      
      private var m_tip:F_itemTip;
      
      private var m_showVisible:Boolean;
      
      public function GradualPreOpen()
      {
         super();
         this.initName();
         this.layer = 9;
         this.closeByEsc = false;
         this.addChild(this.m_content);
      }
      
      public function get showVisible() : Boolean
      {
         return m_showVisible;
      }
      
      private function initName() : void
      {
         m_content = Global.g_ResourcesManager.getResForDisObj("Fla_GradualOpen_PreOpen") as MovieClip;
         m_btnHide = new F_button(m_content["fla_btnHide"] as SimpleButton);
         m_btnShow = new F_button(m_content["fla_btnShow"] as SimpleButton);
         m_btnShow.visible = false;
         m_mcPreOpen = m_content["fla_mcPreOpen"] as MovieClip;
         m_txtName = new F_label(m_mcPreOpen["fla_txtName"] as TextField);
         m_bitmapFunc = new ResetBitmap();
         (m_mcPreOpen["fla_mcIconHolder"] as MovieClip).addChild(m_bitmapFunc);
         m_tip = new F_itemTip(m_mcPreOpen);
         m_tip.tipContent = "";
      }
      
      override public function show() : void
      {
         super.show();
         m_btnHide.addEventListener("click",onHide);
         m_btnShow.addEventListener("click",onShow);
      }
      
      override public function hide() : void
      {
         super.hide();
         m_btnHide.removeEventListener("click",onHide);
         m_btnShow.removeEventListener("click",onShow);
      }
      
      private function onHide(param1:MouseEvent) : void
      {
         setVisible(false);
      }
      
      private function onShow(param1:MouseEvent) : void
      {
         setVisible(true);
      }
      
      public function setVisible(param1:Boolean) : void
      {
         m_showVisible = param1;
         m_btnShow.visible = !param1;
         m_btnHide.visible = param1;
         m_mcPreOpen.visible = param1;
      }
      
      public function setData(param1:OneOpenItem) : void
      {
         m_data = param1;
         refresh();
      }
      
      public function refresh() : void
      {
         if(!m_data || staticCFG.currentFightArea != 0 || NewGuideControl.getInstance().isInGuide())
         {
            this.hide();
            return;
         }
         if(!this.isPopUp)
         {
            this.show();
         }
         this.setVisible(true);
         m_txtName.text = m_data.buttonName;
         m_bitmapFunc.getBitmapDataByStr("icon_" + ITEM_NAMES[m_data.openId]);
         m_tip.tipContent = m_data.openLv + "级开启";
      }
   }
}

