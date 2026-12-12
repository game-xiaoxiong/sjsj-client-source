package func.miniGame
{
   import cfg.Global;
   import data.GameData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import render.role.PlayerFashion;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   
   public class ScoreExchangePanel extends F_window
   {
      
      private static const EXCHANGE_ITEM_COUNT:int = 8;
      
      private var m_exchangeItemVec:Vector.<ExchangeItem>;
      
      private var m_totalScore:F_label;
      
      private var m_playerImg:MovieClip;
      
      private var m_preBtn:F_button;
      
      private var m_nextBtn:F_button;
      
      private var m_currentPage:int;
      
      private var m_totalPage:int;
      
      private var m_pagesLabel:F_label;
      
      private var m_ItemCount:int;
      
      public function ScoreExchangePanel(param1:MovieClip = null, param2:int = 0)
      {
         super(param1);
      }
      
      public function set ItemCount(param1:int) : void
      {
         m_ItemCount = param1;
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         moveable = false;
         m_barType = 2;
         m_resourceList = ["Score_Exchange_Res"];
         this.x += 162;
         this.y += 5;
      }
      
      override public function show() : void
      {
         super.show();
         this.refresh();
      }
      
      override public function hide() : void
      {
         super.hide();
         if(!m_loadCompleted)
         {
            return;
         }
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_Jifenduihuan_panel1") as MovieClip;
         initName();
         this.refresh();
         super.createChildren();
      }
      
      private function initName() : void
      {
         var _loc1_:int = 0;
         this.m_currentPage = 1;
         this.m_ItemCount = MiniGameExchangeXMLData.getInstance().ItemCount;
         this.m_totalPage = this.m_ItemCount / 8 + 1;
         m_playerImg = m_mainView["fla_playerImg"];
         m_preBtn = new F_button(m_mainView["fla_btnShangyiye"]);
         m_nextBtn = new F_button(m_mainView["fla_btnXiayiye"]);
         m_pagesLabel = new F_label(m_mainView["fla_TextFanye"]);
         m_preBtn.addEventListener("click",onPreBtnClicked);
         m_nextBtn.addEventListener("click",onNextBtnClicked);
         var _loc2_:PlayerFashion = new PlayerFashion();
         _loc2_.reset(GameData.me);
         _loc2_.setNationIconPosition(-60,-30);
         trace(_loc2_.x);
         trace(_loc2_.y);
         _loc2_.x = 88;
         _loc2_.y = 230;
         m_playerImg.addChild(_loc2_);
         m_exchangeItemVec = new Vector.<ExchangeItem>();
         _loc1_ = 0;
         while(_loc1_ < 8)
         {
            m_exchangeItemVec.push(new ExchangeItem(m_mainView["fla_duihuan" + (_loc1_ + 1)] as MovieClip,_loc1_));
            _loc1_++;
         }
         m_totalScore = new F_label(m_mainView["fla_textField_score"]);
      }
      
      public function onPreBtnClicked(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         if(this.m_currentPage > 1)
         {
            --this.m_currentPage;
            while(m_exchangeItemVec.length > 0)
            {
               m_exchangeItemVec[0].geZi.removeIcon();
               m_exchangeItemVec[0].content.visible = false;
               m_exchangeItemVec[0].removeEventOfBtn();
               m_exchangeItemVec.shift();
            }
            _loc2_ = (this.m_currentPage - 1) * 8;
            while(_loc2_ < (this.m_currentPage - 1) * 8 + 8)
            {
               if(_loc2_ < this.m_ItemCount)
               {
                  _loc3_ = _loc2_ % 8;
                  m_exchangeItemVec.push(new ExchangeItem(m_mainView["fla_duihuan" + (_loc3_ + 1)] as MovieClip,_loc2_));
                  m_exchangeItemVec[_loc3_].content.visible = true;
               }
               _loc2_++;
            }
         }
         m_pagesLabel.text = this.m_currentPage + "/" + m_totalPage;
      }
      
      public function onNextBtnClicked(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         if(this.m_currentPage < this.m_totalPage)
         {
            ++this.m_currentPage;
            while(m_exchangeItemVec.length > 0)
            {
               m_exchangeItemVec[0].geZi.removeIcon();
               m_exchangeItemVec[0].content.visible = false;
               m_exchangeItemVec[0].removeEventOfBtn();
               m_exchangeItemVec.shift();
            }
            _loc2_ = (this.m_currentPage - 1) * 8;
            while(_loc2_ < (this.m_currentPage - 1) * 8 + 8)
            {
               if(_loc2_ < this.m_ItemCount)
               {
                  _loc3_ = _loc2_ % 8;
                  m_exchangeItemVec.push(new ExchangeItem(m_mainView["fla_duihuan" + (_loc3_ + 1)] as MovieClip,_loc2_));
                  m_exchangeItemVec[_loc3_].content.visible = true;
               }
               _loc2_++;
            }
         }
         m_pagesLabel.text = this.m_currentPage + "/" + m_totalPage;
      }
      
      public function refresh() : void
      {
         var _loc1_:int = 0;
         if(!this.m_loadCompleted)
         {
            return;
         }
         _loc1_ = 0;
         while(_loc1_ < 8)
         {
            if(!(this.m_currentPage == this.m_totalPage && this.m_ItemCount % 8 == _loc1_))
            {
               m_exchangeItemVec[_loc1_].refresh();
            }
            _loc1_++;
         }
         m_totalScore.textField.textColor = 16777215;
         m_totalScore.text = MiniGameModule.getInstance().miniGameScore + "";
         m_pagesLabel.text = this.m_currentPage + "/" + m_totalPage;
      }
   }
}

