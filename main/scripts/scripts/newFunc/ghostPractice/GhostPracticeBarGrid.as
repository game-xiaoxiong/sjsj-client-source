package newFunc.ghostPractice
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import utils.ColorTool;
   import wx.core.UIComponent;
   
   public class GhostPracticeBarGrid extends UIComponent
   {
      
      private var m_content:MovieClip;
      
      private var m_btnUseItem:SimpleButton;
      
      private var m_bar:MovieClip;
      
      private var m_index:int;
      
      private var m_progress:int;
      
      private var m_txtPorgress:TextField;
      
      public function GhostPracticeBarGrid(param1:int, param2:MovieClip)
      {
         super();
         m_content = param2;
         m_index = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         this.m_btnUseItem = m_content["fla_btnUseItem"] as SimpleButton;
         this.m_btnUseItem.addEventListener("click",onUseItemClick);
         m_bar = m_content["fla_mcBar"];
         m_bar.gotoAndStop(0);
         m_txtPorgress = m_content["fla_txtProgress"];
      }
      
      private function onUseItemClick(param1:MouseEvent) : void
      {
         trace("onUseItemClick onUseItemClick onUseItemClick");
         GhostPracticeControl.getInstance().openUseItem(m_index,true);
      }
      
      public function updateProgress(param1:int) : void
      {
         var _loc2_:int = 0;
         if(param1 < 10000)
         {
            _loc2_ = Math.round(param1 / 250);
            m_progress = _loc2_ * 100 / 40;
            m_txtPorgress.text = _loc2_ + "/40";
         }
         else
         {
            m_progress = 100;
            m_txtPorgress.text = "40/40";
         }
         this.m_bar.gotoAndStop(m_progress);
         this.m_btnUseItem.filters = null;
         if(GhostPracticeControl.getInstance().ghostSpecId == "")
         {
            this.m_btnUseItem.filters = ColorTool.FILTER_GREY_COLOR;
         }
      }
   }
}

