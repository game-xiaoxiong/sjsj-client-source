package func.StarImage
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.driveYearBeast.DriveYearBeastControl;
   import func.driveYearBeast.DriveYearBeastExchangePanel;
   import net.protocol.starImage.Send;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_tabBar;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   import utils.StringUtil;
   import wx.events.ItemClickEvent;
   
   public class MoZhenFuActivity extends CommonWindow
   {
      
      private var m_tabBar:F_tabBar;
      
      private var m_currentPage:int;
      
      private var m_mcTask:MovieClip;
      
      private var m_mcExch:DriveYearBeastExchangePanel;
      
      private var m_mcReward:MovieClip;
      
      private var m_btnTask:SimpleButton;
      
      private var m_mcTaskClose:SimpleButton;
      
      private var m_taskList:Array;
      
      private var m_exchList:Array;
      
      private var m_rewardList:Array;
      
      private var m_btnPrePageTask:SimpleButton;
      
      private var m_btnNextPageTask:SimpleButton;
      
      private var m_txtPageNumTask:TextField;
      
      private var m_curPageTask:int = 1;
      
      private var m_maxPageTask:int = 1;
      
      private var m_btnPrePageExch:SimpleButton;
      
      private var m_btnNextPageExch:SimpleButton;
      
      private var m_txtPageNumExch:TextField;
      
      private var m_curPageExch:int = 1;
      
      private var m_maxPageExch:int = 1;
      
      private var m_channel:int;
      
      private var m_channelBar:F_tabBar;
      
      private var m_mcBg:MovieClip;
      
      private var m_progressBar:MovieClip;
      
      private var m_btnGet:SimpleButton;
      
      private var m_btnTuPo:SimpleButton;
      
      private var m_txtCount:F_label;
      
      private var m_material:F_absGrid;
      
      private var m_costId:int;
      
      private var _curStep:int;
      
      public function MoZhenFuActivity()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_tabBar = new F_tabBar();
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage1"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage2"]);
         m_tabBar.addEventListener("itemClick",onItemClick);
         m_currentPage = 1;
         m_mcTask = m_mainView["fla_mcTask"];
         m_mcTask.visible = false;
         m_mcTaskClose = m_mcTask["fla_btnClose"];
         m_mcTaskClose.addEventListener("click",onTaskClose);
         m_mcExch = new DriveYearBeastExchangePanel(m_mainView["fla_mcExch"]);
         m_mcExch.visible = false;
         m_mcReward = m_mainView["fla_mcReward"];
         m_channelBar = new F_tabBar();
         m_channelBar.pushSimpleBtn(m_mcReward["fla_btnChannel1"]);
         m_channelBar.pushSimpleBtn(m_mcReward["fla_btnChannel2"]);
         m_channelBar.pushSimpleBtn(m_mcReward["fla_btnChannel3"]);
         m_channelBar.addEventListener("itemClick",onChannelClick);
         m_channel = 1;
         m_taskList = [];
         m_rewardList = [];
         m_channelList = [];
         m_exchList = [];
         _loc1_ = 0;
         while(_loc1_ < 7)
         {
            if(_loc1_ < 5)
            {
               m_taskList.push(new StarImageTaskItem(m_mcTask["fla_mcTaskItem" + _loc1_]));
            }
            m_rewardList.push(new StarImageRewardItem(_loc1_ + 1,m_mcReward["fla_mcStarReward"]["fla_mcStarReward" + (_loc1_ + 1)]));
            _loc1_++;
         }
         m_btnPrePageTask = m_mcTask["fla_mcPage"]["fla_btnPrePage"];
         m_btnNextPageTask = m_mcTask["fla_mcPage"]["fla_btnNextPage"];
         m_btnPrePageTask.addEventListener("click",onPrePageTask);
         m_btnNextPageTask.addEventListener("click",onNextPageTask);
         m_txtPageNumTask = m_mcTask["fla_mcPage"]["fla_textPageNum"];
         m_mcBg = m_mcReward["fla_mcBg"];
         m_progressBar = m_mcReward["fla_mcActive"]["fla_mcBar"];
         m_progressBar.gotoAndStop(1);
         m_mcBg.gotoAndStop(1);
         m_btnTask = m_mcReward["fla_mcActive"]["fla_btnActive"];
         m_btnTuPo = m_mcReward["fla_mcActive"]["fla_btnTuPo"];
         m_btnGet = m_mcReward["fla_btnReset"];
         m_txtCount = new F_label(m_mcReward["fla_mcActive"]["fla_txtCount"]);
         m_material = new F_absGrid(0,m_mcReward["fla_mcActive"]["fla_mcMaterial"]);
         m_btnTask.addEventListener("click",onActiveClick);
         m_btnTuPo.addEventListener("click",onTupoClick);
         m_btnGet.addEventListener("click",onGetClick);
      }
      
      private function onTaskClose(param1:MouseEvent) : void
      {
         m_mcTask.visible = false;
      }
      
      private function onActiveClick(param1:MouseEvent) : void
      {
         m_mcTask.visible = true;
         Update();
      }
      
      private function onTupoClick(param1:MouseEvent) : void
      {
         var _loc2_:PropBaseData = null;
         if(!m_active)
         {
            _loc2_ = GameData.g_propList.getProp(m_costId);
            PromptControl.getInstance().autoDestroyText(_loc2_.name + "数量不足");
            return;
         }
         if(StarImageControl.getInstance().currStage == 3 && StarImageControl.getInstance().starPoint == 7)
         {
            PromptControl.getInstance().autoDestroyText("已完成");
            return;
         }
         Send.sendActiveStarPoint(StarImageControl.getInstance().currStage,StarImageControl.getInstance().starPoint);
      }
      
      private function onPrePageTask(param1:MouseEvent) : void
      {
         if(m_curPageTask > 1)
         {
            m_curPageTask = m_curPageTask - 1;
            updateTask();
         }
      }
      
      private function onNextPageTask(param1:MouseEvent) : void
      {
         if(m_curPageTask < m_maxPageTask)
         {
            m_curPageTask = m_curPageTask + 1;
            updateTask();
         }
      }
      
      private function onPrePageExch(param1:MouseEvent) : void
      {
         if(m_curPageExch > 1)
         {
            m_curPageExch = m_curPageExch - 1;
            updateExch();
         }
      }
      
      private function onNextPageExch(param1:MouseEvent) : void
      {
         if(m_curPageExchk < m_maxPageExch)
         {
            m_curPageExch = m_curPageExch + 1;
            updateExch();
         }
      }
      
      private function onChannelClick(param1:ItemClickEvent) : void
      {
         m_channel = this.m_channelBar.selectIndex;
         Update();
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         this.m_currentPage = this.m_tabBar.selectIndex;
         m_mcTask.visible = false;
         Update();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "StarImagePanel";
         mainViewClass = "SJ_StarImageMain";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         Update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         Update();
      }
      
      public function showPage(param1:int) : void
      {
         m_currentPage = param1;
         Update();
      }
      
      private function onGetClick(param1:MouseEvent) : void
      {
         if(StarImageControl.getInstance().currStage < 3 || StarImageControl.getInstance().starPoint < 7)
         {
            PromptControl.getInstance().autoDestroyText("完成所有阶段后可领取");
            return;
         }
         if(StarImageControl.getInstance().bigRewardStatus == 1)
         {
            PromptControl.getInstance().autoDestroyText("已领取过了");
            return;
         }
         Send.sendGetBigReward();
      }
      
      public function Update() : void
      {
         if(!m_mainView)
         {
            return;
         }
         this.m_channelBar.setSelectIndexWithoutDispatchEvent(m_channel);
         m_mcBg.gotoAndStop(m_channel);
         this.m_tabBar.setSelectIndexWithoutDispatchEvent(m_currentPage);
         switch(m_currentPage - 1)
         {
            case 0:
               m_mcExch.visible = false;
               m_mcReward.visible = true;
               updateReward();
               break;
            case 1:
               m_mcExch.visible = true;
               m_mcReward.visible = false;
               m_mcExch.update();
         }
         if(m_mcTask.visible == true)
         {
            updateTask();
         }
      }
      
      private function updateTask() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         m_maxPageTask = (StarImageControl.getInstance().taskRewardList.length + 5 - 1) / 5;
         _loc2_ = 0;
         while(_loc2_ < 5)
         {
            _loc1_ = (m_curPageTask - 1) * 5 + _loc2_;
            m_taskList[_loc2_].update(StarImageControl.getInstance().taskRewardList[_loc1_]);
            _loc2_++;
         }
         m_txtPageNumTask.text = m_curPageTask + "/" + m_maxPageTask;
      }
      
      private function updateReward() : void
      {
         var _loc5_:int = 0;
         var _loc2_:Object = null;
         var _loc3_:Array = null;
         var _loc6_:Array = null;
         var _loc4_:int = 0;
         var _loc1_:Array = StarImageControl.getInstance().getExchangeList(m_channel);
         if(_loc1_)
         {
            _loc5_ = 0;
            while(_loc5_ < m_rewardList.length)
            {
               m_rewardList[_loc5_].update(m_channel,_loc1_[_loc5_]);
               if(_loc5_ < 3)
               {
                  if(!StarImageControl.getInstance().checkChannelOpen(_loc5_ + 1))
                  {
                     m_channelBar.setButtonEnable(_loc5_ + 1,false);
                  }
                  else
                  {
                     m_channelBar.setButtonEnable(_loc5_ + 1,true);
                  }
               }
               _loc5_++;
            }
         }
         if(StarImageControl.getInstance().checkOpenPanel())
         {
            _loc2_ = StarImageControl.getInstance().getExchangePoint(m_channel,StarImageControl.getInstance().starPoint + 1);
            if(_loc2_)
            {
               m_active = false;
               _loc3_ = StringUtil.extractStringToArray(_loc2_["Cost"],";");
               _loc6_ = StringUtil.extractStringToIntArray(_loc3_[0]);
               m_costId = _loc6_[0];
               m_material.addOrUpdateIconByPropId(_loc6_[0]);
               m_own = DriveYearBeastControl.getInstance().getResNum(m_costId);
               if(m_own < _loc6_[1])
               {
                  m_txtCount.htmlText = "<font color=\'#ff0000\'>" + m_own + "/" + _loc6_[1] + "</font>";
               }
               else
               {
                  m_active = true;
                  m_txtCount.htmlText = "<font color=\'#00ff00\'>" + m_own + "/" + _loc6_[1] + "</font>";
               }
            }
            _loc4_ = Math.ceil(StarImageControl.getInstance().starPoint / 7 * 100);
            m_progressBar.gotoAndStop(_loc4_);
            m_btnTuPo.visible = true;
            if(m_channel < StarImageControl.getInstance().currStage)
            {
               m_btnTuPo.visible = false;
               m_progressBar.gotoAndStop(100);
            }
            m_btnGet.visible = true;
            if(StarImageControl.getInstance().bigRewardStatus == 1)
            {
               m_btnGet.visible = false;
            }
            if(StarImageControl.getInstance().currStage < 3 || StarImageControl.getInstance().starPoint < 7)
            {
               m_btnGet.filters = ColorTool.FILTER_GREY_COLOR;
            }
            else
            {
               m_btnGet.filters = [];
            }
         }
      }
   }
}

