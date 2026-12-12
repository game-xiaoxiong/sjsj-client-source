package newFunc.soulStory
{
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import ui.vip.DisplayObjectWithScrollBar;
   import uiComponent.scrollBar.F_scrollBar;
   import uiComponent.text.F_label;
   import utils.StringUtil;
   import wx.events.ScrollEvent;
   
   public class StoryItemPanel
   {
      
      private var m_content:MovieClip;
      
      private var m_txtStory:F_label;
      
      private var m_scrollBar:F_scrollBar;
      
      private var m_link:DisplayObjectWithScrollBar;
      
      private var m_txtDesc:F_label;
      
      private var m_mcDesc:MovieClip;
      
      public function StoryItemPanel(param1:MovieClip)
      {
         super();
         m_content = param1;
         init();
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
      
      private function init() : void
      {
         m_txtStory = new F_label(m_content["fla_txtStoryNum"]);
         m_mcDesc = m_content["fla_content"]["fla_mcDescribeContent"] as MovieClip;
         m_txtDesc = new F_label(m_mcDesc["fla_textRightDescribe"] as TextField);
         m_scrollBar = new F_scrollBar(m_content["fla_content"]["fla_mcScrollBar"],"vertical",Global.g_Stage);
         m_scrollBar.addEventListener("scroll",onScrollHandler);
         m_scrollBar.pageSize = 369.5;
         m_scrollBar.maximum = 0 + m_mcDesc.height;
         m_scrollBar.minimum = 0;
         m_link = new DisplayObjectWithScrollBar(m_mcDesc,m_scrollBar);
         m_link.setEdge(0,true);
         m_link.resetCrollBar();
         m_link.toEdge();
      }
      
      public function update(param1:int) : void
      {
         var _loc2_:String = StringUtil.replace(SoulStoryControl.getInstance().m_soulStory.storyArr[param1 - 1],"\\n","\n");
         m_txtDesc.text = _loc2_;
         this.m_txtDesc.textField.height = this.m_txtDesc.textField.textHeight + 10;
         this.m_link.resetCrollBar();
         this.m_link.toEdge();
         m_txtStory.text = "武魂故事" + getNum(param1);
      }
      
      private function onScrollHandler(param1:ScrollEvent) : void
      {
         var _loc2_:Rectangle = this.m_content.scrollRect;
         var _loc3_:int = int(param1.position);
         _loc2_.y = this.m_scrollBar.minimum + param1.position;
         this.m_content.scrollRect = _loc2_;
      }
      
      private function getNum(param1:int) : String
      {
         switch(param1 - 1)
         {
            case 0:
               return "(一)";
            case 1:
               return "(二)";
            case 2:
               return "(三)";
            case 3:
               return "(四)";
            default:
               return "";
         }
      }
   }
}

