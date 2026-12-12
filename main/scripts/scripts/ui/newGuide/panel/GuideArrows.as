package ui.newGuide.panel
{
   import flash.events.Event;
   import utils.DisplayTool;
   import wx.core.UIComponent;
   
   public class GuideArrows extends UIComponent
   {
      
      public static const ARROW_CONFIRM:String = "ARROW_CONFIRM";
      
      public static const ARROW_HIDE:String = "ARROW_HIDE";
      
      private var m_tipPanel:GuideTipPanel;
      
      public function GuideArrows()
      {
         super();
         initName();
      }
      
      private function initName() : void
      {
         this.m_tipPanel = new GuideTipPanel();
         this.addChild(this.m_tipPanel);
         this.mouseChildren = true;
         this.mouseEnabled = false;
      }
      
      public function setText(param1:String, param2:String = "", param3:String = "", param4:String = "", param5:String = "") : void
      {
         this.m_tipPanel.resetText(param1,param3,param4,param5,param2);
         this.m_tipPanel.addEventListener("complete",onConfirm);
      }
      
      public function showConfirm() : void
      {
         this.m_tipPanel.showClickHint();
      }
      
      public function hideConfirm() : void
      {
         this.m_tipPanel.hideClickHint();
      }
      
      public function set dir(param1:int) : void
      {
         if(param1 == -1)
         {
            this.m_tipPanel.dir = param1;
         }
         else
         {
            this.m_tipPanel.dir = 1;
         }
      }
      
      override public function set visible(param1:Boolean) : void
      {
         super.visible = param1;
         if(param1)
         {
            DisplayTool.playMovieClip(m_tipPanel);
         }
         else
         {
            DisplayTool.stopMovieClip(m_tipPanel);
         }
      }
      
      private function onConfirm(param1:Event) : void
      {
         this.dispatchEvent(new Event("ARROW_CONFIRM"));
      }
   }
}

