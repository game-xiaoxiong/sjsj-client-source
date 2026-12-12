package func.barracks.godCamp.teamPass
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.barracks.godCamp.GodCampControl;
   import func.barracks.godCamp.teamRank.CampRankControl;
   import ui.prompt.PromptControl;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   import wx.core.UIComponent;
   
   public class CampTeamPassGrid extends UIComponent
   {
      
      private var m_content:MovieClip;
      
      private var m_txtDesc:F_label;
      
      private var m_txtTime:F_label;
      
      private var m_mcTitle:MovieClip;
      
      private var m_btnGo:SimpleButton;
      
      private var m_btnNotStart:SimpleButton;
      
      private var m_index:int;
      
      private var m_objXml:Object;
      
      public function CampTeamPassGrid(param1:int, param2:MovieClip)
      {
         super();
         m_content = param2;
         m_index = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         m_txtTime = new F_label(m_content["fla_txtTime"]);
         m_txtDesc = new F_label(m_content["fla_txtDesc"]);
         m_mcTitle = m_content["fla_mcTitle"];
         m_mcTitle.gotoAndStop(1);
         m_btnGo = m_content["fla_btnGo"] as SimpleButton;
         m_btnGo.addEventListener("click",onGoClick);
         m_btnNotStart = m_content["fla_btnNotStart"] as SimpleButton;
         m_btnNotStart.addEventListener("click",onNotStartClick);
      }
      
      private function onGoClick(param1:MouseEvent) : void
      {
         if(CampRankControl.getInstance().challengeCount >= int(m_objXml["Count"]))
         {
            PromptControl.getInstance().autoDestroyText("今日挑战次数已用完");
            return;
         }
         GodCampControl.getInstance().closeAllPanel();
         CampRankControl.getInstance().goPass(this.m_objXml);
      }
      
      private function onNotStartClick(param1:MouseEvent) : void
      {
         PromptControl.getInstance().autoDestroyText("副本活动未到开启时间");
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:int = 0;
         m_objXml = param1;
         if(m_objXml)
         {
            _loc2_ = int(param1["PassId"]);
            m_txtDesc.text = param1["Desc"];
            m_txtTime.text = param1["Time"];
            m_mcTitle.gotoAndStop(int(param1["Id"]));
            if(_loc2_ == CampRankControl.getInstance().passId)
            {
               if(CampRankControl.getInstance().passStatus == 0)
               {
                  this.m_btnNotStart.visible = true;
                  this.m_btnGo.visible = false;
               }
               else
               {
                  this.m_btnNotStart.visible = false;
                  this.m_btnGo.visible = true;
                  if(CampRankControl.getInstance().challengeCount >= int(param1["Count"]))
                  {
                     this.m_btnGo.filters = ColorTool.FILTER_GREY_COLOR;
                  }
                  else
                  {
                     this.m_btnGo.filters = null;
                  }
               }
               m_txtDesc.htmlText = param1["Desc"] + " <font color=\'#CC3300\'>(" + CampRankControl.getInstance().challengeCount + "/" + param1["Count"] + ")</font>";
            }
            else
            {
               this.m_btnGo.visible = false;
               this.m_btnNotStart.visible = false;
            }
            this.m_content.visible = true;
         }
         else
         {
            this.m_content.visible = false;
         }
      }
   }
}

