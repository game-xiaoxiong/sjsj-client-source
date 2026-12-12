package func.kongmingLatern.panel.prepare
{
   import cfg.Global;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.kongmingLatern.KongmingLaternControl;
   import func.kongmingLatern.data.KongmingAllData;
   import func.kongmingLatern.data.KongmingWishData;
   import func.kongmingLatern.protocal.KongmingSend;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import ui.topButton.TopButtonControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import uiComponent.window.WindowPage;
   import utils.ColorTool;
   import utils.DateManage;
   
   public class KongmingLaternPrepare extends WindowPage
   {
      
      private var m_chooseItem:F_absGrid;
      
      private var m_mcChosen:MovieClip;
      
      private var m_selectItems:Array;
      
      private var m_txtFireCount:F_label;
      
      private var m_btnStart:SimpleButton;
      
      private var _btnGo1:F_button;
      
      private var m_mcGot:MovieClip;
      
      private var m_mcLatern:MovieClip;
      
      private var m_txtTime:KongmingPrepareTween;
      
      private var m_txtFCount:F_label;
      
      private var m_mcGrid:F_absGrid;
      
      private var m_isLastDay:Boolean = false;
      
      public function KongmingLaternPrepare(param1:MovieClip, param2:int)
      {
         super(param1,param2);
      }
      
      override protected function initName() : void
      {
         var _loc3_:int = 0;
         var _loc2_:F_button = null;
         var _loc1_:Object = TopButtonControl.getInstance().getActitiyDataByActId(12);
         var _loc4_:int = int(_loc1_["EndTime"]);
         var _loc5_:int = DateManage.getInstance().getCheckedNowTime().time / 1000;
         m_isLastDay = _loc5_ > _loc4_ - 86400;
         m_mcChosen = m_content["fla_mcSelected"] as MovieClip;
         m_chooseItem = new F_absGrid(0,m_mcChosen["fla_mcItem"] as MovieClip);
         m_txtFireCount = new F_label(m_content["fla_txtFireCount"] as TextField);
         m_btnStart = m_content["fla_btnStart"] as SimpleButton;
         if(m_isLastDay)
         {
            m_btnStart.enabled = false;
            m_btnStart.mouseEnabled = false;
            m_btnStart.filters = ColorTool.FILTER_GREY_COLOR;
         }
         m_mcLatern = m_content["fla_mcLatern"] as MovieClip;
         m_mcLatern.stop();
         m_txtTime = new KongmingPrepareTween(m_content["fla_txtCoolTime"] as TextField);
         m_selectItems = [];
         _loc3_ = 1;
         while(_loc3_ <= 4)
         {
            _loc2_ = new F_button(m_content["fla_btnItem" + _loc3_] as SimpleButton);
            _loc2_.index = _loc3_;
            _loc2_.enabled = !m_isLastDay;
            m_selectItems.push(_loc2_);
            _loc3_++;
         }
         m_txtFCount = new F_label(m_content["fla_txtCount"] as TextField);
         m_mcGrid = new F_absGrid(0,m_content["fla_mcGrid"] as MovieClip);
         _btnGo1 = new F_button(m_content["fla_btn0"] as SimpleButton);
         m_mcGrid.addOrUpdateIconByPropId(18624);
         m_mcGot = m_content["fla_mcGot"];
         m_mcGot.visible = false;
      }
      
      override public function addInit() : void
      {
         m_btnStart.addEventListener("click",onStart);
         _btnGo1.addEventListener("click",onGoAdventure1);
         for each(var _loc1_:F_button in m_selectItems)
         {
            _loc1_.addEventListener("click",onSelect);
         }
         m_mcLatern.addEventListener("complete",onMovieEnd);
         m_txtTime.addEventListener("complete",onCoolDown);
         this.startTimer();
         Global.g_LocalEvents.addEventListener("Kongming_Latern_ShowMovie",onShowMovie);
      }
      
      override public function removeInit() : void
      {
         m_btnStart.filters = null;
         m_btnStart.removeEventListener("click",onStart);
         _btnGo1.removeEventListener("click",onGoAdventure1);
         for each(var _loc1_:F_button in m_selectItems)
         {
            _loc1_.removeEventListener("click",onSelect);
         }
         m_mcLatern.removeEventListener("complete",onMovieEnd);
         m_txtTime.removeEventListener("complete",onCoolDown);
         m_txtTime.stop();
         Global.g_LocalEvents.removeEventListener("Kongming_Latern_ShowMovie",onShowMovie);
      }
      
      private function startTimer() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         if(m_txtTime)
         {
            _loc2_ = DateManage.getInstance().getTime().time / 1000;
            _loc1_ = KongmingLaternControl.getInstance().allData.nextWishTimeStamp;
            if(_loc1_ > _loc2_)
            {
               m_txtTime.start(_loc1_);
               m_mcLatern.visible = false;
               m_btnStart.filters = ColorTool.FILTER_GREY_COLOR;
            }
            else
            {
               this.onCoolDown();
            }
         }
      }
      
      private function onCoolDown(param1:Event = null) : void
      {
         m_mcLatern.gotoAndStop(1);
         m_mcLatern.visible = true;
         m_btnStart.filters = m_isLastDay ? ColorTool.FILTER_GREY_COLOR : null;
      }
      
      private function onMovieEnd(param1:Event) : void
      {
         m_mcLatern.visible = false;
         m_mcLatern.stop();
         this.startTimer();
         var _loc4_:String = "小武将，记得明天来看看愿望有没有实现哦~";
         var _loc2_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc4_,"猫猫神的祝福");
         var _loc3_:PropBaseData = GameData.g_propList.getProp(12155);
         if(_loc3_)
         {
            _loc2_.pustProp(_loc3_);
         }
         PromptWindowControl.getInstance().prompt(_loc2_);
      }
      
      public function onShowMovie(param1:LocalEvent) : void
      {
         m_mcLatern.visible = true;
         m_mcLatern.play();
         m_mcLatern.addFrameScript(m_mcLatern.totalFrames - 1,movieEnd);
      }
      
      private function movieEnd() : void
      {
         onMovieEnd(null);
      }
      
      private function onGoAdventure1(param1:MouseEvent) : void
      {
         KongmingSend.extraReward();
      }
      
      private function onStart(param1:MouseEvent) : void
      {
         var _loc6_:String = null;
         var _loc5_:PromptMsgCanCallBack = null;
         var _loc7_:int = DateManage.getInstance().getTime().time / 1000;
         var _loc2_:int = KongmingLaternControl.getInstance().allData.nextWishTimeStamp;
         if(_loc2_ > _loc7_)
         {
            PromptControl.getInstance().autoDestroyText("许愿等待状态中");
            return;
         }
         var _loc3_:KongmingAllData = KongmingLaternControl.getInstance().allData;
         if(_loc3_.fireCount < 1)
         {
            _loc6_ = "许愿牌用光啦！参与新春送祝福、青龙衔玉等活动可获得许愿牌哦~~";
            _loc5_ = new PromptMsgCanCallBack(_loc6_,"猫猫神的指引");
            PromptWindowControl.getInstance().prompt(_loc5_);
            return;
         }
         var _loc4_:KongmingWishData = _loc3_.chooseData;
         if(_loc4_)
         {
            KongmingSend.flyALatern(_loc4_.wishId);
            m_chooseItem.addOrUpdateIcon(null);
         }
         else
         {
            _loc6_ = "请选择心愿物品再挂上许愿牌";
            _loc5_ = new PromptMsgCanCallBack(_loc6_,"系统提示");
            _loc5_.yesLabel = "我知道了";
            PromptWindowControl.getInstance().prompt(_loc5_);
         }
      }
      
      private function onSelect(param1:MouseEvent) : void
      {
         var _loc2_:F_button = param1.target as F_button;
         KongmingLaternControl.getInstance().openChoosePanel(_loc2_.index);
      }
      
      override public function refresh(param1:int) : void
      {
         var _loc3_:PropBaseData = null;
         var _loc2_:KongmingAllData = KongmingLaternControl.getInstance().allData;
         if(_loc2_.chooseData)
         {
            _loc3_ = GameData.g_propList.getProp(_loc2_.chooseData.itemList[0][0]);
            if(_loc3_)
            {
               _loc3_.curHeapNum = _loc2_.chooseData.itemList[0][1];
            }
            m_chooseItem.addOrUpdateIcon(_loc3_);
         }
         else
         {
            m_chooseItem.addOrUpdateIcon(null);
         }
         m_txtFireCount.text = "拥有：许愿牌x" + _loc2_.fireCount;
         m_txtFCount.text = "" + _loc2_.totalWishTimes + "/20";
         this._btnGo1.visible = _loc2_.extra != 1;
         this.m_mcGot.visible = _loc2_.extra == 1;
         if(_loc2_.totalWishTimes < 20)
         {
            _btnGo1.button.filters = ColorTool.FILTER_GREY_COLOR;
         }
         else
         {
            _btnGo1.button.filters = null;
         }
         this.startTimer();
      }
   }
}

