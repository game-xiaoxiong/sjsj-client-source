package ui.masterApprentice
{
   import control.ui.SocialControl;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.LinkUtils;
   import utils.StringUtil;
   import wx.core.UIComponent;
   
   public class MasterApprenticeTaskGrid extends UIComponent
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_btnGo:SimpleButton;
      
      private var m_txtTask:F_label;
      
      private var m_txtProgress:F_label;
      
      private var m_txtScore:F_label;
      
      private var m_data:Object;
      
      private var m_grid:F_absGrid;
      
      private var m_mcGet:MovieClip;
      
      public function MasterApprenticeTaskGrid(param1:int, param2:MovieClip)
      {
         super();
         m_content = param2;
         m_index = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         m_txtTask = new F_label(m_content["fla_txtTask"]);
         m_txtProgress = new F_label(m_content["fla_txtProgress"]);
         m_txtScore = new F_label(m_content["fla_txtScore"]);
         m_grid = new F_absGrid(0,m_content["fla_mcItem"]);
         m_mcGet = m_content["fla_mcGet"];
         m_btnGo = m_content["fla_btnGo"] as SimpleButton;
         this.m_btnGo.addEventListener("click",onGoClick);
         this.m_content.visible = false;
      }
      
      private function onGoClick(param1:MouseEvent) : void
      {
         LinkUtils.gotoTask(int(this.m_data["goType"]),int(this.m_data["GoParam"]));
         SocialControl.getInstance().closeSocialPanel();
      }
      
      public function setData(param1:Array) : void
      {
         var _loc2_:Vector.<PropBaseData> = undefined;
         if(param1)
         {
            m_data = MasterApprenticeControl.getInstance().taskDic.getValue(param1[0]);
            this.m_txtTask.text = m_data["Desc"];
            this.m_txtScore.text = m_data["Credit"];
            this.m_txtProgress.text = param1[1] + "/" + m_data["Progress"];
            this.m_btnGo.visible = param1[2] == 0;
            this.m_mcGet.visible = param1[2] == 1;
            if(MasterApprenticeControl.getInstance().identity == 2)
            {
               _loc2_ = StringUtil.readRewardVecFromXML(m_data["MasterReward"]);
            }
            else
            {
               _loc2_ = StringUtil.readRewardVecFromXML(m_data["RewardList"]);
            }
            m_grid.addOrUpdateIcon(_loc2_[0]);
            this.m_content.visible = true;
         }
         else
         {
            this.m_content.visible = false;
         }
      }
   }
}

