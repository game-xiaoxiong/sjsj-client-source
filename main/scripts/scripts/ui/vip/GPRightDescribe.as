package ui.vip
{
   import cfg.Global;
   import control.gp.GPControl;
   import control.load.ResetBitmap;
   import data.gp.GPLevelData;
   import data.taskData.TaskDataUtil;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import uiComponent.scrollBar.F_scrollBar;
   import uiComponent.text.F_label;
   import utils.SWFUtils;
   
   public class GPRightDescribe
   {
      
      private const BitmapArr:Array = ["","GP_RIGHT1_TEXT_Png","GP_RIGHT2_TEXT_Png","GP_RIGHT3_TEXT_Png","GP_RIGHT4_TEXT_Png","GP_RIGHT5_TEXT_Png","GP_RIGHT6_TEXT_Png"];
      
      private var m_content:MovieClip;
      
      private var m_mcDescribeContent:MovieClip;
      
      private var m_textRightDescribe:F_label;
      
      private var m_mcGPRightName:MovieClip;
      
      private var m_scrollBar:F_scrollBar;
      
      private var m_link:DisplayObjectWithScrollBar;
      
      private var m_resetBitmap:ResetBitmap;
      
      public function GPRightDescribe(param1:MovieClip)
      {
         super();
         this.m_content = param1;
         this.initName();
      }
      
      private function initName() : void
      {
         m_mcDescribeContent = m_content["fla_mcDescribeContent"] as MovieClip;
         m_textRightDescribe = new F_label(m_content["fla_mcDescribeContent"]["fla_textRightDescribe"] as TextField);
         m_mcGPRightName = m_content["fla_mcDescribeContent"]["fla_mcGPRightName"] as MovieClip;
         m_scrollBar = new F_scrollBar(m_content["fla_mcScrollBar"] as MovieClip,"vertical",Global.g_Stage);
         m_scrollBar.pageSize = 167;
         m_resetBitmap = new ResetBitmap();
         SWFUtils.replaceDisplayObject(this.m_mcGPRightName,m_resetBitmap);
         var _loc1_:Number = m_mcDescribeContent.y;
         m_link = new DisplayObjectWithScrollBar(m_mcDescribeContent,m_scrollBar);
         m_link.setEdge(_loc1_,true);
         m_link.resetCrollBar();
         m_link.toEdge();
      }
      
      public function setLevel(param1:int) : void
      {
         var _loc2_:GPLevelData = GPControl.getInstance().getGPLevelData(param1);
         this.m_textRightDescribe.htmlText = TaskDataUtil.convertTextColor(_loc2_.rightDescribe);
         this.m_textRightDescribe.textField.height = this.m_textRightDescribe.textField.textHeight + 10;
         this.m_link.resetCrollBar();
         this.m_link.toEdge();
         this.m_resetBitmap.getBitmapDataByStr("GP_RIGHT" + param1 + "_TEXT_Png");
         this.m_resetBitmap.x = 10;
         this.m_resetBitmap.y = 5;
         if(param1 >= 7)
         {
            this.m_resetBitmap.x = 12;
            this.m_resetBitmap.y = 8;
         }
         if(param1 >= 11)
         {
            this.m_resetBitmap.y = 7;
         }
      }
   }
}

