package ui.evaluate
{
   import cfg.Global;
   import control.mouse.grid.AbsGrid;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.text.TextField;
   import uiComponent.text.F_label;
   import wx.core.UIComponent;
   
   public class EvaluateGetItem extends UIComponent
   {
      
      private var m_content:MovieClip;
      
      private var m_mcAll:MovieClip;
      
      private var m_mcHolder:MovieClip;
      
      private var m_mcItemHolder:MovieClip;
      
      private var m_mcNew:MovieClip;
      
      private var m_textItemNum:F_label;
      
      private var m_grid:AbsGrid;
      
      public function EvaluateGetItem()
      {
         super();
         initName();
         this.m_content.x = -123;
         this.m_content.y = -105;
         this.addChild(this.m_content);
      }
      
      private function initName() : void
      {
         m_content = Global.g_ResourcesManager.getResForDisObj("Fla_EvaluateGetItem") as MovieClip;
         m_mcAll = m_content["fla_mcAll"] as MovieClip;
         m_mcHolder = m_content["fla_mcAll"]["fla_mcHolder"] as MovieClip;
         m_mcItemHolder = m_content["fla_mcAll"]["fla_mcHolder"]["fla_mcItemHolder"] as MovieClip;
         m_textItemNum = new F_label(m_content["fla_mcAll"]["fla_mcHolder"]["fla_textItemNum"] as TextField);
         m_mcNew = m_mcHolder["fla_mcNew"] as MovieClip;
         m_mcNew.stop();
         m_mcAll.stop();
         m_grid = new AbsGrid();
         m_mcItemHolder.addChild(m_grid);
      }
      
      public function toEnd() : void
      {
         this.getData();
         this.m_content.gotoAndStop(this.m_content.totalFrames - 1);
         m_mcNew.play();
      }
      
      public function toBegin() : void
      {
         this.m_content.gotoAndStop(1);
         m_mcNew.stop();
      }
      
      private function getData() : void
      {
         var _loc1_:EvaluateData = EvaluateControl.getInstance().data;
         var _loc3_:int = _loc1_.itemNum;
         var _loc2_:int = _loc1_.itemId;
         this.m_textItemNum.text = _loc3_.toString();
         if(_loc2_ != 0)
         {
            this.getItemIcon(_loc2_);
         }
      }
      
      private function getItemIcon(param1:int) : void
      {
         var _loc2_:PropBaseData = GameData.g_propList.getProp(param1);
         if(_loc2_)
         {
            this.m_grid.addOrUpdateIcon(_loc2_);
         }
      }
      
      public function playValue() : void
      {
         this.getData();
         this.m_content.gotoAndPlay(1);
         this.m_content.addEventListener("STOP",onStop);
         m_mcNew.play();
      }
      
      private function onStop(param1:Event) : void
      {
         this.dispatchEvent(new Event("complete"));
         this.m_content.removeEventListener("STOP",onStop);
      }
   }
}

