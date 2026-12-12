package func.yecha.ui
{
   import control.prompt.PromptWindowControl;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.text.TextField;
   import func.chuochuowo.newChuoChuo.ChuoChuoWoCfg;
   import func.chuochuowo.newChuoChuo.ChuoChuoWoModule;
   import func.chuochuowo.newChuoChuo.data.ChuoChuoWoData;
   import func.chuochuowo.newChuoChuo.ui.ChuoChuoGotAvatar;
   import func.chuochuowo.newChuoChuo.ui.ChuoExchangePage;
   import func.mallActivity.MallMainViewControl;
   import func.rewardBubble.RewardBubbleControl;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   
   public class YechaTreasurePanel extends CommonWindow
   {
      
      private var m_exchangePage:ChuoExchangePage;
      
      private var m_sunCeBtn:F_button;
      
      private var m_funcData:ChuoChuoWoData;
      
      private var m_mcLook:MovieClip;
      
      private var m_btnTreasureVec:Vector.<F_button>;
      
      private var m_txtCharge:TextField;
      
      private var m_txtAlready:TextField;
      
      private var m_goToShopBtn:F_button;
      
      private var m_txtChance:TextField;
      
      private var m_avatarGotVec:Vector.<ChuoChuoGotAvatar> = new Vector.<ChuoChuoGotAvatar>();
      
      private var m_curAvatarId:int = -1;
      
      private var m_firstUpdateFlag:Boolean = true;
      
      private var m_btnIndex:int;
      
      public function YechaTreasurePanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc1_:MovieClip = null;
         var _loc4_:Point = null;
         super.abs_initChildrenName();
         m_funcData = ChuoChuoWoModule.getInstance().funcData;
         m_btnTreasureVec = new Vector.<F_button>();
         _loc3_ = 1;
         while(_loc3_ <= 2)
         {
            m_btnTreasureVec.push(new F_button(m_mainView["fla_btn" + _loc3_]));
            m_btnTreasureVec[_loc3_ - 1].addEventListener("click",onTreasureClick);
            _loc3_++;
         }
         _loc2_ = 1;
         while(_loc2_ <= ChuoChuoWoCfg.ICON_ARR.length)
         {
            m_avatarGotVec.push(new ChuoChuoGotAvatar(m_mainView["fla_YiHuoDeTouXiang" + _loc2_],_loc2_));
            _loc1_ = m_mainView["fla_YiHuoDeTouXiang" + _loc2_];
            _loc4_ = _loc1_.localToGlobal(new Point(0,0));
            ChuoChuoWoModule.getInstance().pushAvatarPos(_loc2_,_loc4_);
            _loc2_++;
         }
         m_mcLook = m_mainView["fla_mcLook"];
         m_mcLook.stop();
         m_exchangePage = new ChuoExchangePage(m_mainView["fla_mcExchangePanel"],this,0);
         this.m_sunCeBtn = new F_button(m_mainView["fla_btnGetAvatar"]);
         this.m_sunCeBtn.addEventListener("click",onSunCeBtnClicked);
         m_txtAlready = m_mainView["fla_txtLeaveAvatar"];
         this.m_goToShopBtn = new F_button(m_mainView["fla_GoToShopBtn"]);
         this.m_goToShopBtn.addEventListener("click",onGoToShopBtnClicked);
         m_txtChance = m_mainView["fla_txtChance"];
         m_txtCharge = m_mainView["fla_txtCharge"];
      }
      
      private function onLookFrame(param1:Event) : void
      {
         var _loc2_:int = 0;
         if(m_mcLook.currentFrame == m_mcLook.totalFrames)
         {
            ChuoChuoWoModule.getInstance().requestTreasure(m_btnIndex == 0 ? 10 : 1);
            m_mcLook.removeEventListener("enterFrame",onLookFrame);
            m_mcLook.gotoAndStop(1);
            _loc2_ = 0;
            while(_loc2_ < m_btnTreasureVec.length)
            {
               m_btnTreasureVec[_loc2_].enabled = true;
               _loc2_++;
            }
         }
      }
      
      public function startToFly(param1:int) : void
      {
         m_curAvatarId = param1;
         var _loc3_:int = int(ChuoChuoWoCfg.ICON_ARR[param1 - 1]);
         var _loc2_:Point = m_mainView.localToGlobal(new Point(423,404));
         var _loc4_:Point = ChuoChuoWoModule.getInstance().getEndPoint(param1);
         RewardBubbleControl.getInstance().addBubble(_loc3_,1,_loc2_,0,_loc4_,updateTheGotGrid,0,false);
      }
      
      public function updateTheGotGrid(param1:Object = null) : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = m_curAvatarId;
         _loc3_ = 1;
         while(_loc3_ <= ChuoChuoWoCfg.ICON_ARR.length)
         {
            updateShineGrid(_loc3_);
            _loc3_++;
         }
      }
      
      private function updateShineGrid(param1:int) : void
      {
         if(m_avatarGotVec[param1 - 1])
         {
            m_avatarGotVec[param1 - 1].update();
         }
      }
      
      private function onTreasureClick(param1:MouseEvent) : void
      {
         var i:int;
         var _str:String;
         var _prompt:PromptMsgCanCallBack;
         var evt:MouseEvent = param1;
         var goToShop:* = function():void
         {
            MallMainViewControl.getInstance().openMallMainView();
         };
         m_btnIndex = m_btnTreasureVec.indexOf(evt.currentTarget);
         if(ChuoChuoWoModule.getInstance().checkCanChuo(m_btnIndex == 0 ? 10 : 1))
         {
            m_mcLook.addEventListener("enterFrame",onLookFrame);
            m_mcLook.gotoAndPlay(1);
            i = 0;
            while(i < m_btnTreasureVec.length)
            {
               m_btnTreasureVec[i].enabled = false;
               i = i + 1;
            }
         }
         else
         {
            _str = "探宝次数不足，商城每消费20元宝获得一次探宝机会";
            _prompt = new PromptMsgCanCallBack(_str,"系统提示",4);
            _prompt.yesLabel = "前往商城";
            _prompt.noLabel = "取消";
            _prompt.yesCallBack = goToShop;
            PromptWindowControl.getInstance().prompt(_prompt);
            PromptControl.getInstance().autoDestroyTextAtMousePosition("可以探宝的次数不足");
         }
      }
      
      protected function onGoToShopBtnClicked(param1:MouseEvent) : void
      {
         MallMainViewControl.getInstance().openMallMainView(false);
      }
      
      protected function onKaiTongGPBtnClicked(param1:Event) : void
      {
         ChuoChuoWoModule.getInstance().openGpKaiTongPanel();
      }
      
      private function onSunCeBtnClicked(param1:MouseEvent) : void
      {
         ChuoChuoWoModule.getInstance().wantLiuShanAvatar();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "YechaTreasure";
         mainViewClass = "YechaTreasure_MainView_Mc";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenHide() : void
      {
         super.updateWhenHide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         var _loc1_:int = 0;
         super.updateWhenMainDataChange();
         m_exchangePage.updateItems();
         m_txtChance.text = m_funcData.leaveTime[0];
         m_txtCharge.text = m_funcData.payed.toString();
         m_txtAlready.text = m_funcData.timeSpecialExchange.toString() + "/4";
         if(m_firstUpdateFlag)
         {
            _loc1_ = 0;
            while(_loc1_ < ChuoChuoWoCfg.ICON_ARR.length)
            {
               m_avatarGotVec[_loc1_].update();
               _loc1_++;
            }
            m_firstUpdateFlag = false;
         }
      }
      
      override protected function updateWhenShow() : void
      {
         var _loc1_:int = 0;
         super.updateWhenShow();
         _loc1_ = 0;
         while(_loc1_ < ChuoChuoWoCfg.ICON_ARR.length)
         {
            m_avatarGotVec[_loc1_].update();
            _loc1_++;
         }
      }
   }
}

