package func.lingJu
{
   import control.TimeManage;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.driveYearBeast.DriveYearBeastControl;
   import func.driveYearBeast.DriveYearBeastSend;
   import func.driveYearBeast.DriveYearBeastTaskItem;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import utils.ColorTool;
   
   public class LingJuTaskPanel
   {
      
      private var m_content:MovieClip;
      
      private var m_btnGo:F_button;
      
      private var m_btnRefresh:SimpleButton;
      
      private var m_page:int = 9;
      
      private var m_vecTask:Vector.<DriveYearBeastTaskItem>;
      
      private var m_btnSpeed:SimpleButton;
      
      private var m_mcBuild:MovieClip;
      
      private var m_mcBuildProgress:MovieClip;
      
      private var m_btnReward:F_button;
      
      private var m_btnExchange:F_button;
      
      private var m_gridReward:F_absGrid;
      
      private var m_gridVec:Vector.<F_absGrid> = new Vector.<F_absGrid>();
      
      private var m_progress:int;
      
      private var m_textNum:TextField;
      
      private var m_textTime:TextField;
      
      private var m_time:int;
      
      private var tage:Boolean;
      
      private var m_arr:Array;
      
      public function LingJuTaskPanel(param1:MovieClip)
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
         var _loc1_:int = 0;
         m_btnGo = new F_button(m_content["fla_btnGO"]);
         m_btnGo.addEventListener("click",onGo);
         m_btnRefresh = m_content["fla_btnRefresh"];
         m_btnRefresh.addEventListener("click",onRefresh);
         m_btnExchange = new F_button(m_content["fla_btnExchange"]);
         m_btnExchange.addEventListener("click",onExchange);
         m_btnExchange.visible = false;
         m_vecTask = new Vector.<DriveYearBeastTaskItem>();
         _loc1_ = 0;
         while(_loc1_ < m_page)
         {
            if(_loc1_ < 3)
            {
               m_gridVec.push(new F_absGrid(0,m_content["fla_mcGrid" + _loc1_]));
            }
            m_vecTask.push(new DriveYearBeastTaskItem(m_content["fla_taskItem" + _loc1_]));
            _loc1_++;
         }
         m_btnSpeed = m_content["fla_btnSpeed"];
         m_btnSpeed.addEventListener("click",onSpeed);
         m_mcBuild = m_content["fla_mcBuild"];
         m_mcBuild.gotoAndStop(1);
         m_mcBuildProgress = m_content["fla_mcBuildProgress"];
         m_mcBuildProgress.gotoAndStop(1);
         m_btnReward = new F_button(m_content["fla_btnReward"]);
         m_btnReward.addEventListener("click",onReward);
         m_gridReward = new F_absGrid(0,m_content["fla_gridReward"]);
         m_gridReward.addOrUpdateIconByPropId(22123);
         m_textNum = m_content["fla_mcBuildProgress"]["fla_txtCount"];
         m_textTime = m_content["fla_textTime"];
      }
      
      private function onExchange(param1:MouseEvent) : void
      {
         var _loc4_:String = null;
         var _loc2_:PromptMsgCanCallBack = null;
         var _loc3_:int = (m_arr[0] + m_arr[1] + m_arr[2]) / 5;
         if(_loc3_ == 0)
         {
            PromptControl.getInstance().autoDestroyText("材料不足兑换礼包");
         }
         else
         {
            _loc4_ = "您确定使用" + _loc3_ * 5 + "个材料兑换" + _loc3_ + "个铜雀台礼包吗？";
            _loc2_ = new PromptMsgCanCallBack(_loc4_,"系统提示",4,onOK2);
            PromptWindowControl.getInstance().prompt(_loc2_);
         }
      }
      
      private function onOK2() : void
      {
         LingJuSend.requestBuildPlatformExchange();
      }
      
      private function onGo(param1:MouseEvent) : void
      {
         LingJuControl.getInstance().openBuildPanel();
      }
      
      private function onSpeed(param1:MouseEvent) : void
      {
         var _loc3_:String = null;
         var _loc2_:PromptMsgCanCallBack = null;
         if(m_time > 0)
         {
            _loc3_ = "你还有" + m_time + "分钟建造完成，确认用" + m_time * 2 + "元宝加速吗？";
            _loc2_ = new PromptMsgCanCallBack(_loc3_,"系统提示",4,onOK1);
            PromptWindowControl.getInstance().prompt(_loc2_);
         }
      }
      
      private function onOK1() : void
      {
         LingJuSend.requestBuildPlatformReductTime(m_time);
      }
      
      private function onReward(param1:MouseEvent) : void
      {
         if(m_progress == 1000)
         {
            LingJuSend.requestBuildPlatformReward();
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("");
         }
      }
      
      private function onRefresh(param1:MouseEvent) : void
      {
         var _loc3_:String = null;
         if(DriveYearBeastControl.getInstance().checkAllTaskComplete())
         {
            PromptControl.getInstance().autoDestroyText("任务已经全部领取完成");
            return;
         }
         if(tage)
         {
            _loc3_ = "你还有未领取奖励的任务，确认刷新吗？";
         }
         if(DriveYearBeastControl.m_refreshNum > 2)
         {
            _loc3_ = "确定用10个元宝刷新任务列表吗？";
            var _loc2_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc3_,"系统提示",4,onOK);
            _loc2_.tipContent = "刷新后有可能把未领取奖励的任务刷走哦";
            PromptWindowControl.getInstance().prompt(_loc2_);
            return;
         }
         DriveYearBeastSend.requestRefreshData();
      }
      
      private function onOK() : void
      {
         DriveYearBeastSend.requestRefreshData();
      }
      
      public function update() : void
      {
         var _loc4_:int = 0;
         var _loc3_:PropBaseData = null;
         var _loc6_:Array = null;
         var _loc2_:Object = null;
         var _loc1_:int = 0;
         m_progress = LingJuControl.m_curProgress;
         if(m_progress < 250)
         {
            m_mcBuild.gotoAndStop(1);
         }
         else if(m_progress < 500 && m_progress > 249)
         {
            m_mcBuild.gotoAndStop(2);
         }
         else if(m_progress < 750 && m_progress > 499)
         {
            m_mcBuild.gotoAndStop(3);
         }
         else if(m_progress < 1000 && m_progress > 749)
         {
            m_mcBuild.gotoAndStop(4);
         }
         m_textNum.htmlText = m_progress + "/1000";
         m_mcBuildProgress.gotoAndStop(int(m_progress / 10));
         if(m_progress == 1000)
         {
            m_btnReward.button.filters = [];
            m_btnGo.enabled = false;
            m_mcBuild.gotoAndStop(5);
            m_btnSpeed.visible = false;
            m_textTime.htmlText = "已完成修建";
         }
         else
         {
            m_btnReward.button.filters = ColorTool.FILTER_GREY_COLOR;
            m_btnGo.enabled = true;
         }
         var _loc5_:int = LingJuControl.getInstance().getTime();
         if(_loc5_ > 0)
         {
            m_btnGo.enabled = false;
            m_btnSpeed.visible = true;
            m_textTime.visible = true;
            TimeManage.getInstance().add(1000,updateRefreshTime);
         }
         else
         {
            m_textTime.visible = false;
            m_btnSpeed.visible = false;
         }
         if(LingJuControl.m_bigReward == 1)
         {
            m_btnReward.visible = false;
            m_btnExchange.visible = true;
            m_btnGo.visible = false;
            m_btnSpeed.visible = false;
            m_textTime.visible = true;
            m_textTime.x = 60;
            m_textTime.htmlText = "5个材料可兑换1个铜雀台礼包";
         }
         m_arr = LingJuControl.m_arr;
         _loc4_ = 0;
         while(_loc4_ < m_page)
         {
            if(_loc4_ < 3)
            {
               _loc3_ = GameData.g_propList.getProp(LingJuControl.m_propList[_loc4_]);
               if(m_arr[_loc4_] == 0)
               {
                  m_gridVec[_loc4_].enabled = false;
               }
               else
               {
                  m_gridVec[_loc4_].enabled = true;
                  _loc3_.curHeapNum = m_arr[_loc4_];
               }
               m_gridVec[_loc4_].addOrUpdateIcon(_loc3_);
            }
            _loc6_ = DriveYearBeastControl.getInstance().m_taskArr[_loc4_];
            if(_loc6_)
            {
               _loc2_ = DriveYearBeastControl.getInstance().getTaskCFG(_loc6_[0]);
               _loc1_ = int(_loc2_["Progress"]);
               if(_loc6_[2] == 0 && _loc6_[1] > _loc1_)
               {
                  tage = true;
               }
            }
            m_vecTask[_loc4_].update(_loc6_,_loc2_);
            _loc4_++;
         }
      }
      
      private function updateRefreshTime() : void
      {
         var _loc1_:int = LingJuControl.getInstance().getTime();
         m_time = (_loc1_ - 3) / 60 + 1;
         if(_loc1_ > 0)
         {
            m_btnGo.enabled = false;
            m_textTime.htmlText = "还需要" + TimeManage.getInstance().getTime(_loc1_) + "分钟建造完成";
         }
         else
         {
            LingJuSend.requestAllData();
            m_btnGo.enabled = true;
            TimeManage.getInstance().remove(updateRefreshTime);
         }
      }
   }
}

