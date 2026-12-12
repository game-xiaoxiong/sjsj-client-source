package newFunc.becomeStronger
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.utils.setTimeout;
   import uiComponent.text.F_label;
   import utils.LinkUtils;
   import wx.core.UIComponent;
   
   public class StrongerItemGrid extends UIComponent
   {
      
      private var m_content:MovieClip;
      
      private var m_txtTitle:F_label;
      
      private var m_txtDesc:F_label;
      
      private var m_btnGo:SimpleButton;
      
      private var m_mcIcon:MovieClip;
      
      private var m_xmlData:Object;
      
      public function StrongerItemGrid(param1:int, param2:MovieClip)
      {
         super();
         m_content = param2;
         m_index = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         this.m_content.visible = false;
         m_txtTitle = new F_label(m_content["fla_txtTitle"]);
         m_txtDesc = new F_label(m_content["fla_txtDesc"]);
         m_mcIcon = m_content["fla_mcIcon"];
         m_mcIcon.gotoAndStop(1);
         this.m_btnGo = m_content["fla_btnGo"] as SimpleButton;
         this.m_btnGo.addEventListener("click",gotoClick);
      }
      
      private function gotoClick(param1:MouseEvent) : void
      {
         var evt:MouseEvent = param1;
         if(this.m_xmlData)
         {
            LinkUtils.gotoTask(int(m_xmlData["goType"]),int(m_xmlData["GoParam"]));
            setTimeout(function():void
            {
               BecomeStrongerControl.getInstance().closePanel();
            },50);
         }
      }
      
      public function setData(param1:Object) : void
      {
         this.m_xmlData = param1;
         if(param1)
         {
            this.m_txtTitle.text = param1["title"];
            this.m_txtDesc.text = param1["desc"];
            this.m_mcIcon.gotoAndStop(int(param1["ID"]));
            this.m_content.visible = true;
         }
         else
         {
            this.m_content.visible = false;
         }
      }
   }
}

