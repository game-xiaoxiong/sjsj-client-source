package ui.newGuide.panel
{
   import cfg.Global;
   import data.taskData.TaskDataUtil;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import uiComponent.text.F_label;
   import wx.core.UIComponent;
   
   public class GuideTipPanel extends UIComponent
   {
      
      private var m_text:String;
      
      private var m_key:String;
      
      private var m_color:String;
      
      private var m_textGuideText:TextField;
      
      private var m_textGuideHint:TextField;
      
      private var m_textGuideStep:F_label;
      
      private var m_content:MovieClip;
      
      private var m_mcBackGround:MovieClip;
      
      private var m_mcClickHint:MovieClip;
      
      private var m_mcStepGround:MovieClip;
      
      public function GuideTipPanel()
      {
         super();
         initName();
         this.addChild(this.m_content);
         this.mouseChildren = true;
         this.mouseEnabled = false;
         this.m_content.mouseChildren = true;
         this.m_content.mouseEnabled = false;
         this.m_mcBackGround.mouseEnabled = false;
         this.m_mcBackGround.mouseChildren = false;
      }
      
      private function initName() : void
      {
         m_content = Global.g_ResourcesManager.getResForDisObj("Fla_GuideTipPanel") as MovieClip;
         m_textGuideText = m_content["fla_textGuideText"] as TextField;
         m_textGuideHint = m_content["fla_textGuideHint"] as TextField;
         m_textGuideStep = new F_label(m_content["fla_textGuideStep"] as TextField);
         m_mcBackGround = m_content["fla_mcBackGround"] as MovieClip;
         m_mcClickHint = m_content["fla_mcClickHint"] as MovieClip;
         m_mcStepGround = m_content["fla_mcStepGround"] as MovieClip;
         m_textGuideText.selectable = false;
         m_textGuideHint.selectable = false;
      }
      
      public function set dir(param1:int) : void
      {
         this.m_mcBackGround.scaleX = -1 * param1;
         trace("结束之后的scaleX:",this.m_mcBackGround.scaleX);
      }
      
      public function resetText(param1:String, param2:String, param3:String, param4:String, param5:String) : void
      {
         m_text = param1;
         m_key = param3;
         m_color = param4;
         this.m_textGuideText.htmlText = TaskDataUtil.convertTextColor(param1);
         m_textGuideHint.text = param2;
         m_textGuideStep.text = param5;
         if(param5 == "")
         {
            m_mcStepGround.visible = false;
         }
         else
         {
            m_mcStepGround.visible = true;
         }
      }
      
      public function showClickHint() : void
      {
         this.m_mcClickHint.visible = true;
      }
      
      public function hideClickHint() : void
      {
         this.m_mcClickHint.visible = false;
      }
      
      private function pareText(param1:String, param2:Array, param3:String) : String
      {
         var _loc4_:String = null;
         for(_loc4_ in param2)
         {
            param1 = param1.replace(param2[_loc4_],"<font size=\'14\' color=\'" + param3 + "\'>" + param2[_loc4_] + "</font>");
         }
         return "<font color=\"#ffffff\">" + param1 + "</font>";
      }
   }
}

