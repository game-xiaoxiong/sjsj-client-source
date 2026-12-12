package func.chuochuowo.newChuoChuo.ui
{
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.text.TextField;
   import func.chuochuowo.newChuoChuo.ChuoChuoWoCfg;
   import func.chuochuowo.newChuoChuo.ChuoChuoWoModule;
   import func.chuochuowo.newChuoChuo.data.ChuoChuoWoData;
   import func.mallActivity.MallMainViewControl;
   import ui.commonComponent.CommonWindow;
   import ui.topButton.TopButtonControl;
   import uiComponent.button.F_button;
   import uiComponent.button.F_tabBar;
   import wx.events.ItemClickEvent;
   
   public class ChuoChuoWoPanel extends CommonWindow
   {
      
      private var m_avatarGotVec:Vector.<ChuoChuoGotAvatar> = new Vector.<ChuoChuoGotAvatar>();
      
      private var m_funcData:ChuoChuoWoData;
      
      private var m_firstUpdateFlag:Boolean = true;
      
      private var m_sunCeBtn:F_button;
      
      private var m_currentPage:int;
      
      private var m_tabbar:F_tabBar;
      
      private var m_btnChuoChuo:F_button;
      
      private var m_btnExchange:F_button;
      
      private var m_chuoPage:ChuoChuoPage;
      
      private var m_exchangePage:ChuoExchangePage;
      
      private var m_txtAlready:TextField;
      
      private var m_page1Panel:MovieClip;
      
      private var m_page2Panel:MovieClip;
      
      private var m_goToShopBtn:F_button;
      
      private var m_redPoint:MovieClip;
      
      private var m_txtDate:TextField;
      
      public function ChuoChuoWoPanel()
      {
         super();
      }
      
      public function setGunzi(param1:int) : void
      {
         if(m_chuoPage)
         {
            m_chuoPage.setGunzi(param1);
         }
      }
      
      public function get exchangePage() : ChuoExchangePage
      {
         return m_exchangePage;
      }
      
      public function get chuoPage() : ChuoChuoPage
      {
         return m_chuoPage;
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc2_:MovieClip = null;
         var _loc7_:Point = null;
         var _loc3_:Array = null;
         var _loc4_:Array = null;
         super.abs_initChildrenName();
         m_mainView.x = 35;
         m_mainView.y = 10;
         this.m_redPoint = m_mainView["fla_mcRedPoint"];
         this.m_sunCeBtn = new F_button(m_mainView["fla_LingQuSunCeBtn"]);
         this.m_sunCeBtn.addEventListener("click",onSunCeBtnClicked);
         m_txtAlready = m_mainView["fla_txtAlready"];
         m_txtAlready.text = "0";
         this.m_goToShopBtn = new F_button(m_mainView["fla_GoToShopBtn"]);
         this.m_goToShopBtn.addEventListener("click",onGoToShopBtnClicked);
         m_tabbar = new F_tabBar();
         m_page1Panel = m_mainView["fla_mc1"];
         m_page2Panel = m_mainView["fla_mc2"];
         m_chuoPage = new ChuoChuoPage(m_mainView["fla_mcChuoChuoPanel"],this,0);
         m_exchangePage = new ChuoExchangePage(m_mainView["fla_mcExchangePanel"],this,0);
         m_tabbar.pushButton(new F_button(m_mainView["fla_btnChuoChuoPanel"]),m_chuoPage.content);
         m_tabbar.pushButton(new F_button(m_mainView["fla_btnExchangePanel"]),m_exchangePage.content);
         m_currentPage = 1;
         m_tabbar.addEventListener("itemClick",onItemClick);
         var _loc6_:int = 1;
         _loc6_ = 1;
         while(_loc6_ <= ChuoChuoWoCfg.ICON_ARR.length)
         {
            m_avatarGotVec.push(new ChuoChuoGotAvatar(m_mainView["fla_YiHuoDeTouXiang" + _loc6_],_loc6_));
            _loc2_ = m_mainView["fla_YiHuoDeTouXiang" + _loc6_];
            _loc7_ = _loc2_.localToGlobal(new Point(0,0));
            ChuoChuoWoModule.getInstance().pushAvatarPos(_loc6_,_loc7_);
            _loc6_++;
         }
         m_funcData = ChuoChuoWoModule.getInstance().funcData;
         m_txtDate = m_mainView["fla_txtDate"];
         var _loc1_:Object = TopButtonControl.getInstance().getActitiyDataByEvent("SCRATCH");
         var _loc8_:String = _loc1_["Param4"];
         var _loc5_:Array = _loc8_.split(";");
         _loc3_ = [];
         _loc4_ = [];
         _loc3_ = _loc5_[0].split(",");
         _loc4_ = _loc5_[1].split(",");
         m_txtDate.text = _loc3_[0] + "." + _loc3_[1] + "-" + _loc4_[0] + "." + _loc4_[1];
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         this.m_currentPage = this.m_tabbar.selectIndex;
         this.update();
      }
      
      public function update() : void
      {
         if(!m_mainView)
         {
            return;
         }
         this.m_tabbar.setSelectIndexWithoutDispatchEvent(m_currentPage);
         switch(m_currentPage - 1)
         {
            case 0:
               m_page1Panel.visible = true;
               m_page2Panel.visible = false;
               break;
            case 1:
               m_page1Panel.visible = false;
               m_page2Panel.visible = true;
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
         resourceName = "ChuoChuoWo";
         mainViewClass = "SJ_ChuoChuoWo_Panel";
         hasMask = true;
         m_barType = 2;
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
         update();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         var _loc1_:int = 0;
         super.updateWhenMainDataChange();
         m_chuoPage.update();
         m_exchangePage.updateItems();
         if(m_funcData.timeSpecialExchange >= 4)
         {
            m_sunCeBtn.visible = false;
            m_redPoint.visible = false;
         }
         else
         {
            m_sunCeBtn.visible = true;
         }
         if(m_firstUpdateFlag || ChuoChuoWoModule.getInstance().m_tenClick)
         {
            _loc1_ = 0;
            while(_loc1_ < ChuoChuoWoCfg.ICON_ARR.length)
            {
               m_avatarGotVec[_loc1_].update();
               _loc1_++;
            }
            m_firstUpdateFlag = false;
         }
         m_txtAlready.text = ChuoChuoWoModule.getInstance().funcData.timeSpecialExchange.toString();
         m_redPoint.visible = ChuoChuoWoModule.getInstance().isHaveRedPoint();
         update();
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
         if(m_tabbar.selectIndex <= 0)
         {
            m_tabbar.selectIndex = 1;
         }
         update();
      }
      
      public function afterChuoChuo(param1:int, param2:int) : void
      {
         m_chuoPage.receiveChuoChuo(param1,param2);
      }
      
      public function updateShineGrid(param1:int) : void
      {
         var _loc2_:int = int(m_avatarGotVec.length);
         if(_loc2_ >= param1)
         {
            if(m_avatarGotVec[param1 - 1])
            {
               m_avatarGotVec[param1 - 1].update();
            }
         }
      }
   }
}

