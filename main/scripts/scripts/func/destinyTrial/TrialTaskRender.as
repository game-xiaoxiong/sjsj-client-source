package func.destinyTrial
{
   import cfg.Global;
   import data.medal.MedalItemData;
   import data.propData.PropBaseData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import net.protocol.destinyTrial.Send;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   import utils.LinkUtils;
   import wx.component.ItemRenderer;
   import wx.core.ISelectable;
   
   public class TrialTaskRender extends ItemRenderer implements ISelectable
   {
      
      private var m_achRender:MovieClip;
      
      private var m_mask1:MovieClip;
      
      private var m_mask2:MovieClip;
      
      private var m_name:F_label;
      
      private var m_point:F_label;
      
      private var m_get:int;
      
      private var m_btnGet:SimpleButton;
      
      private var m_btnGo:SimpleButton;
      
      private var m_got1:MovieClip;
      
      private var m_grid2:F_absGrid;
      
      private var m_grid3:F_absGrid;
      
      private var m_grids:Array;
      
      private var m_achData:MedalItemData;
      
      private var m_selected:Boolean;
      
      private var m_status:int;
      
      private var m_costMoney:int = 0;
      
      private var m_costItem:PropBaseData;
      
      private var m_taskId:int;
      
      private var m_data:Object;
      
      public function TrialTaskRender()
      {
         super();
         initUI();
      }
      
      override public function newInstance() : *
      {
         return new TrialTaskRender();
      }
      
      private function initUI() : void
      {
         m_achRender = Global.g_ResourcesManager.getResForDisObj("SJ_TaskRewardRender") as MovieClip;
         m_name = new F_label(m_achRender["fla_txtTask"]);
         m_point = new F_label(m_achRender["fla_txtExp"]);
         m_got1 = m_achRender["fla_mcGot"] as MovieClip;
         m_btnGet = m_achRender["fla_btnGet"] as SimpleButton;
         m_btnGo = m_achRender["fla_btnGo"] as SimpleButton;
         mouseChildren = true;
         addElement(m_achRender);
         invalidateSize();
         initListener();
      }
      
      public function openInit() : void
      {
         initListener();
         initBackGround();
      }
      
      private function initBackGround() : void
      {
      }
      
      private function initListener() : void
      {
         m_achRender.addEventListener("mouseOver",onMouseOver);
         m_achRender.addEventListener("mouseOut",onMouseOut);
         m_btnGet.addEventListener("click",onGetClickHandler);
         m_btnGo.addEventListener("click",onGoClickHandler);
      }
      
      private function removeListener() : void
      {
         m_achRender.removeEventListener("mouseOver",onMouseOver);
         m_achRender.removeEventListener("mouseOut",onMouseOut);
         m_btnGet.removeEventListener("click",onGetClickHandler);
         m_btnGo.removeEventListener("click",onGoClickHandler);
      }
      
      private function onGoClickHandler(param1:MouseEvent) : void
      {
         if(int(m_data["goType"]) != 0)
         {
            LinkUtils.gotoTask(int(m_data["goType"]),int(m_data["GoParam"]));
            DestinyTrialControl.getInstance().closeDestinyTrial();
         }
      }
      
      private function onGetClickHandler(param1:MouseEvent) : void
      {
         if(m_status == 1)
         {
            PromptControl.getInstance().autoDestroyText("条件未达成");
            return;
         }
         if(m_status == 0)
         {
            PromptControl.getInstance().autoDestroyText("奖励已领取");
            return;
         }
         Send.sendGetDestinyTrialTaskReward(m_taskId);
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
      }
      
      public function onMouseClick(param1:MouseEvent) : void
      {
      }
      
      public function onOtherMouseClick(param1:LocalEvent) : void
      {
      }
      
      public function updateAchInfo(param1:Object) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = 0;
         m_data = param1;
         if(m_data)
         {
            m_taskId = int(param1["SN"]);
            _loc2_ = DestinyTrialControl.getInstance().getTaskStatusData(m_taskId);
            _loc3_ = 0;
            if(_loc2_)
            {
               _loc3_ = int(_loc2_[1]);
            }
            this.m_name.text = param1["Desc"] + "(" + _loc3_ + "/" + param1["Progress"] + ")";
            m_point.text = param1["AddExp"] + "点经验";
            m_status = DestinyTrialControl.getInstance().getTaskRewardStatus(param1);
            this.m_btnGet.visible = m_status == 2;
            this.m_btnGo.visible = m_status == 1;
            this.m_got1.visible = m_status == 0;
            if(int(m_data["goType"]) == 0)
            {
               this.m_btnGo.filters = ColorTool.FILTER_GREY_COLOR;
            }
            else
            {
               this.m_btnGo.filters = null;
            }
         }
      }
      
      public function hideGrids() : void
      {
         m_grid2.visible = false;
         m_grid3.visible = false;
      }
      
      override public function get data() : Object
      {
         return m_achData;
      }
      
      override public function set data(param1:Object) : void
      {
         updateAchInfo(param1);
      }
      
      override protected function measure() : void
      {
         super.measure();
         if(!m_achRender)
         {
            return;
         }
         measuredHeight = m_achRender.height - 8;
         measuredWidth = m_achRender.width;
      }
      
      override public function set visible(param1:Boolean) : void
      {
         super.visible = param1;
         if(!param1)
         {
            destroy();
         }
      }
      
      public function get selected() : Boolean
      {
         return m_selected;
      }
      
      public function set selected(param1:Boolean) : void
      {
         m_selected = param1;
      }
      
      override public function destroy() : void
      {
         super.destroy();
         removeListener();
      }
   }
}

