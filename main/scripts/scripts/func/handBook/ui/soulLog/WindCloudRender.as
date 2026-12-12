package func.handBook.ui.soulLog
{
   import cfg.Global;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import func.handBook.HandBookModule;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   import wx.component.ItemRenderer;
   import wx.core.ISelectable;
   
   public class WindCloudRender extends ItemRenderer implements ISelectable
   {
      
      private var m_achRender:MovieClip;
      
      private var m_mcLine:MovieClip;
      
      private var m_mcLock:MovieClip;
      
      private var m_txtProgressValue:F_label;
      
      private var m_mcSmallItem:MovieClip;
      
      private var m_mcBigItem:MovieClip;
      
      private var m_rewardItem1:WindCloudRewardItem;
      
      private var m_rewardItem2:WindCloudRewardItem;
      
      private var m_rewardData:Object;
      
      private var m_rewardId:int;
      
      public function WindCloudRender()
      {
         super();
         initUI();
      }
      
      override public function newInstance() : *
      {
         return new WindCloudRender();
      }
      
      private function initUI() : void
      {
         m_achRender = Global.g_ResourcesManager.getResForDisObj("SJ_WindCloudReward_Render") as MovieClip;
         this.m_mcLine = m_achRender["fla_mcLine"];
         this.m_mcLine.gotoAndStop(1);
         this.m_mcLock = this.m_achRender["fla_mcLock"];
         this.m_txtProgressValue = new F_label(this.m_achRender["fla_txtProgressValue"]);
         this.m_mcSmallItem = this.m_achRender["fla_mcSmallItem"];
         this.m_mcBigItem = this.m_achRender["fla_mcBigItem"];
         m_rewardItem1 = new WindCloudRewardItem(m_achRender["fla_mcReward1"]);
         m_rewardItem2 = new WindCloudRewardItem(m_achRender["fla_mcReward2"]);
         Global.g_LocalEvents.addEventListener("WIND_CLOUD_REWARD_UPDATE",getRewardUpdate);
         mouseChildren = true;
         addElement(m_achRender);
         invalidateSize();
      }
      
      private function getRewardUpdate(param1:LocalEvent) : void
      {
         if(this.m_rewardData && int(param1.Parameter) == this.m_rewardId)
         {
            this.updateRewardStatus();
         }
      }
      
      public function onMouseClick(param1:MouseEvent) : void
      {
      }
      
      public function onOtherMouseClick(param1:LocalEvent) : void
      {
      }
      
      private function updateRewardStatus() : void
      {
         this.m_mcLock.visible = HandBookModule.getInstance().windCloudRewardData[m_rewardId] == 0;
      }
      
      public function updateAchInfo(param1:Object) : void
      {
         this.m_rewardData = param1;
         var _loc3_:Boolean = int(param1["IsBigReward"]) == 1;
         this.m_mcBigItem.visible = _loc3_;
         this.m_mcSmallItem.visible = !_loc3_;
         if(_loc3_)
         {
            this.m_mcLock.y = 41;
            this.m_txtProgressValue.y = 108;
         }
         else
         {
            this.m_mcLock.y = 49;
            this.m_txtProgressValue.y = 100;
         }
         m_rewardId = int(param1["ID"]);
         this.m_rewardItem1.visible = m_rewardId % 2 != 0;
         this.m_rewardItem2.visible = m_rewardId % 2 == 0;
         if(m_rewardId % 2 != 0)
         {
            this.m_rewardItem1.resetData(param1);
         }
         else
         {
            this.m_rewardItem2.resetData(param1);
         }
         this.m_mcLock.filters = null;
         this.m_mcSmallItem.filters = null;
         this.m_mcBigItem.filters = null;
         var _loc4_:int = int(param1["SectVal"]);
         var _loc2_:int = HandBookModule.getInstance().getAllSoulSectTotalPoint();
         if(_loc2_ >= _loc4_)
         {
            this.m_mcLine.gotoAndStop(2);
            this.m_txtProgressValue.htmlText = "<font color=\'#FCCA00\'>" + _loc2_ + "</font>/" + _loc4_;
         }
         else
         {
            this.m_mcLine.gotoAndStop(1);
            this.m_mcLock.filters = ColorTool.FILTER_GREY_COLOR;
            this.m_mcSmallItem.filters = ColorTool.FILTER_GREY_COLOR;
            this.m_mcBigItem.filters = ColorTool.FILTER_GREY_COLOR;
            this.m_txtProgressValue.htmlText = "<font color=\'#FF0000\'>" + _loc2_ + "</font>/" + _loc4_;
         }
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
         measuredHeight = m_achRender.height;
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

