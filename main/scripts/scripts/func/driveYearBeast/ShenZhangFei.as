package func.driveYearBeast
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.sportGameThird.SportGameThirdControl;
   import func.summerSea.SummerSeaControl;
   import newFunc.dailyQuestioning.DailyQuestioningCallback;
   import newFunc.dailyQuestioning.DailyQuestioningControl;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   import utils.ColorTool;
   import utils.CommonUtils;
   import utils.StringUtil;
   
   public class ShenZhangFei
   {
      
      private var m_content:MovieClip;
      
      private var m_bgState:MovieClip;
      
      private var m_gridReward:F_absGrid;
      
      private var m_gridMaterial:F_absGrid;
      
      private var m_mcHad:MovieClip;
      
      private var m_btnGo:SimpleButton;
      
      private var m_btnCost:SimpleButton;
      
      private var m_btnQiYuan:SimpleButton;
      
      private var m_btnDiscount:SimpleButton;
      
      private var m_mcProgress:MovieClip;
      
      private var m_mcPercentage:TextField;
      
      private var magnifying:int = 1000;
      
      private var rewardIdList:Array;
      
      private var rewardTageList:Array = [250,500,750,1000];
      
      private var m_data:Object;
      
      private var m_materialList:Array;
      
      public function ShenZhangFei(param1:MovieClip)
      {
         super();
         m_content = param1;
         initUI();
      }
      
      private function initUI() : void
      {
         m_bgState = m_content["fla_mcState"];
         m_bgState.gotoAndStop(1);
         m_btnCost = m_content["fla_btnCost"];
         m_btnCost.addEventListener("click",onFix);
         m_btnGo = m_content["fla_btnGo"];
         m_btnGo.addEventListener("click",onGo);
         m_btnQiYuan = m_content["fla_btnQiYuan"];
         m_btnQiYuan.addEventListener("click",onQiYuan);
         m_btnDiscount = m_content["fla_btnBuy"];
         m_btnDiscount.addEventListener("click",onDiscount);
         m_mcProgress = m_content["fla_mcProgress"];
         m_mcProgress.gotoAndStop(1);
         m_mcPercentage = m_content["fla_mcProgress"]["fla_mcPercentage"];
         m_data = SummerSeaControl.getInstance().getRewardDataById(1);
         rewardIdList = CommonUtils.readRewardArrFromXML(m_data["ProgressReward"]);
         m_gridReward = new F_absGrid(0,m_content["fla_gridReward"]);
         var _loc1_:PropBaseData = rewardIdList[0];
         m_gridReward.addOrUpdateIcon(_loc1_);
         m_gridReward.addEventListener("click",onReward);
         m_gridMaterial = new F_absGrid(0,m_content["fla_gridMaterial"]);
         m_mcHad = m_content["fla_mcHad"];
         m_mcHad.visible = false;
         magnifying = int(m_data["TotalProgress"]);
      }
      
      private function onReward(param1:MouseEvent) : void
      {
         DriveYearBeastSend.requestBigReward(1);
      }
      
      private function onFix(param1:MouseEvent) : void
      {
         DriveYearBeastControl.getInstance().openDriveMaterialPanel();
      }
      
      private function onSearch(param1:MouseEvent) : void
      {
         DriveYearBeastControl.getInstance().openTask();
      }
      
      private function onDiscount(param1:MouseEvent) : void
      {
         SummerSeaControl.getInstance().openDiscountPanel();
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
      
      public function update() : void
      {
         var _loc5_:int = 0;
         _loc5_ = 0;
         var _loc7_:int = 0;
         var _loc3_:int = DriveYearBeastControl.getInstance().m_progress1;
         m_materialList = DriveYearBeastControl.getInstance().m_materialList;
         var _loc9_:Object = DriveYearBeastControl.getInstance().getExchangeDataById(2);
         var _loc8_:int = int(String(_loc9_["Param"]).split(",")[0]);
         var _loc2_:PropBaseData = GameData.g_propList.getProp(_loc8_);
         if(m_materialList.length > 0)
         {
            _loc5_ = 0;
            while(_loc5_ < m_materialList.length)
            {
               if(_loc8_ == m_materialList[_loc5_][0])
               {
                  _loc2_.curHeapNum = m_materialList[_loc5_][1];
               }
               _loc5_++;
            }
         }
         m_gridMaterial.addOrUpdateIcon(_loc2_);
         var _loc4_:Vector.<PropBaseData> = StringUtil.readRewardVecFromXML(_loc9_["ProR1"]);
         m_gridReward.addOrUpdateIcon(_loc4_[0]);
         if(_loc3_ == 0)
         {
            m_mcPercentage.htmlText = "<font color=\'#FFFFFF\'>0%</font>";
         }
         else
         {
            m_mcPercentage.htmlText = "<font color=\'#FFFFFF\'>" + (_loc3_ / magnifying * 100).toFixed(1) + "%</font>";
         }
         if(_loc3_ >= magnifying)
         {
            m_mcPercentage.htmlText = "<font color=\'#FFFFFF\'>100%</font>";
         }
         var _loc1_:int = _loc3_ / magnifying * 100;
         m_mcProgress.gotoAndStop(_loc1_);
         _loc5_ = 0;
         while(_loc5_ < 4)
         {
            if(rewardTageList[_loc5_] <= _loc3_)
            {
               m_bgState.gotoAndStop(_loc5_ + 2);
            }
            _loc5_++;
         }
         _loc7_ = 0;
         while(_loc7_ < rewardTageList.length)
         {
            if(rewardTageList[_loc7_] <= _loc3_)
            {
               m_bgState.gotoAndStop(_loc7_ + 2);
            }
            _loc7_++;
         }
         var _loc6_:Array = DriveYearBeastControl.getInstance().m_proArr1;
         if(_loc3_ >= magnifying)
         {
            m_gridReward.content.filters = [];
         }
         else
         {
            m_gridReward.content.filters = ColorTool.FILTER_GREY_COLOR;
         }
         if(_loc6_ != null)
         {
            m_mcHad.visible = _loc6_[0] == 1;
         }
      }
      
      private function onGo(param1:MouseEvent) : void
      {
         SportGameThirdControl.getInstance().openPanel(5);
         DriveYearBeastControl.getInstance().closePanel();
      }
      
      private function onQiYuan(param1:MouseEvent) : void
      {
         if(DailyQuestioningCallback.judge == 1)
         {
            PromptControl.getInstance().autoDestroyText("今日对答已完成,明天再来");
            return;
         }
         DailyQuestioningControl.getInstance().openPanel();
      }
   }
}

