package ui.tanabata.newExchange
{
   import cfg.Global;
   import data.hunterSoul.HunterDataModel;
   import data.tanabata.TanabataModel;
   import event.MainUseEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import module.ModuleManager;
   import module.StaticModule;
   import ui.tanabata.TanabataControl;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   
   public class NewExchange extends F_window
   {
      
      private const ITEM_NUM:int = 5;
      
      private var m_btnArr:Array;
      
      private var m_vecItem:Vector.<ExchangeItem>;
      
      private var m_txtPage:F_label;
      
      private var m_btnPrePage:SimpleButton;
      
      private var m_btnNextPage:SimpleButton;
      
      private var m_curPage:int = 1;
      
      private var m_maxPage:int;
      
      private var m_arrShowTask:Array = [];
      
      public function NewExchange(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         moveable = false;
         m_resourceList = ["NewExhangeUI"];
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_NewExhange_MainUI") as MovieClip;
         this.initPanel();
         super.createChildren();
         this.addInit();
         this.updateItemDate();
         this.updateData();
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         this.addInit();
         this.updateItemDate();
         this.updateData();
      }
      
      override public function hide() : void
      {
         super.hide();
         if(!m_loadCompleted)
         {
            return;
         }
         this.removeInit();
      }
      
      private function initPanel() : void
      {
         var _loc1_:int = 0;
         var _loc2_:F_button = null;
         this.m_btnArr = new Array();
         _loc1_ = 1;
         while(_loc1_ <= 4)
         {
            _loc2_ = new F_button(m_mainView["fla_btnGo" + _loc1_] as SimpleButton);
            _loc2_.index = _loc1_;
            this.m_btnArr.push(_loc2_);
            _loc1_++;
         }
         this.m_vecItem = new Vector.<ExchangeItem>();
         _loc1_ = 0;
         while(_loc1_ < this.ITEM_NUM)
         {
            this.m_vecItem.push(new ExchangeItem(m_mainView["fla_mcItem" + _loc1_]));
            _loc1_++;
         }
         this.m_txtPage = new F_label(m_mainView["fla_txtPage"]);
         this.m_btnNextPage = m_mainView["fla_btnNextPage"];
         this.m_btnPrePage = m_mainView["fla_btnPrepage"];
         this.m_btnNextPage.addEventListener(MouseEvent.CLICK,this.onNextPage);
         this.m_btnPrePage.addEventListener(MouseEvent.CLICK,this.onPrePage);
      }
      
      public function addInit() : void
      {
         var _loc1_:F_button = null;
         for each(_loc1_ in this.m_btnArr)
         {
            _loc1_.addEventListener(MouseEvent.CLICK,this.onGoNow);
         }
      }
      
      public function removeInit() : void
      {
         var _loc1_:F_button = null;
         for each(_loc1_ in this.m_btnArr)
         {
            _loc1_.removeEventListener(MouseEvent.CLICK,this.onGoNow);
         }
      }
      
      public function updateData() : void
      {
         this.updateItemPage();
      }
      
      private function onGoNow(param1:MouseEvent) : void
      {
         this.hide();
         switch((param1.target as F_button).index)
         {
            case 1:
               HunterDataModel.getInstance().selectedPalaceID = HunterDataModel.HUNTER_SOUL_NORMAL;
               ModuleManager.getInstance().openPanel(StaticModule.name_HunterSoul);
               break;
            case 2:
               Global.g_LocalEvents.dispatchEvent(new MainUseEvent(MainUseEvent.OPEN_TO_MAIN,MainUseEvent.OPEN_HELL));
               break;
            case 3:
               TanabataControl.getInstance().openDrums();
               break;
            case 4:
               Global.g_LocalEvents.dispatchEvent(new MainUseEvent(MainUseEvent.OPEN_TO_MAIN,MainUseEvent.OPEN_TYPE_ADVENTURE,225242));
         }
      }
      
      private function onPrePage(param1:MouseEvent) : void
      {
         --this.m_curPage;
         if(this.m_curPage < 1)
         {
            this.m_curPage = 1;
            return;
         }
         this.updateItemPage();
      }
      
      private function onNextPage(param1:MouseEvent) : void
      {
         ++this.m_curPage;
         if(this.m_curPage > this.m_maxPage)
         {
            this.m_curPage = this.m_maxPage;
            return;
         }
         this.updateItemPage();
      }
      
      private function updateItemPage() : void
      {
         var _loc1_:Object = null;
         var _loc2_:int = 0;
         if(this.m_txtPage == null)
         {
            return;
         }
         var _loc3_:int = 0;
         while(_loc3_ < this.ITEM_NUM)
         {
            _loc2_ = (this.m_curPage - 1) * this.ITEM_NUM + _loc3_;
            if(_loc2_ >= 0 && _loc2_ < this.m_arrShowTask.length)
            {
               this.m_vecItem[_loc3_].updateItemData(this.m_arrShowTask[_loc2_]);
            }
            else
            {
               this.m_vecItem[_loc3_].updateItemData(null);
            }
            _loc3_++;
         }
         this.m_txtPage.text = this.m_curPage + "/" + this.m_maxPage;
      }
      
      private function updateItemDate() : void
      {
         if(m_mainView == null)
         {
            return;
         }
         this.m_arrShowTask = TanabataModel.getInstance().getRuleDataByType(TanabataControl.getInstance().selectIndex - 1);
         this.m_maxPage = Math.ceil(this.m_arrShowTask.length / this.ITEM_NUM);
         if(this.m_curPage > this.m_maxPage)
         {
            this.m_curPage = this.m_maxPage;
         }
         this.updateItemPage();
      }
   }
}

