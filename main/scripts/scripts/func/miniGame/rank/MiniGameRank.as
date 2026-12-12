package func.miniGame.rank
{
   import animation.ITween;
   import cfg.Global;
   import control.TweenControl;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.miniGame.MiniGameModule;
   import net.protocol.miniGame.Send;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   
   public class MiniGameRank extends F_window implements ITween
   {
      
      private const REFRESH_TIME:int = 60000;
      
      private var m_items:Vector.<MiniGameRankItem>;
      
      private var m_txtMyRank:F_label;
      
      private var m_mcMyRank:MovieClip;
      
      private var m_btnUpdate:F_button;
      
      private var m_btnView:SimpleButton;
      
      private var m_btnPrePage:SimpleButton;
      
      private var m_btnNextPage:SimpleButton;
      
      private var m_txtPageNum:F_label;
      
      private var m_curPage:int = 1;
      
      private var m_maxPage:int = 1;
      
      private var m_myPage:int;
      
      private var m_module:MiniGameModule;
      
      private var m_count:int;
      
      public function MiniGameRank()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         m_barType = 2;
         m_resourceList = ["MiniGameRank"];
      }
      
      override protected function createChildren() : void
      {
         m_module = MiniGameModule.getInstance();
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_MiniGame_Rank") as MovieClip;
         initPanel();
         super.createChildren();
         this.addAllListener();
         this.requestRankList();
      }
      
      private function initPanel() : void
      {
         var _loc2_:int = 0;
         m_items = new Vector.<MiniGameRankItem>();
         _loc2_ = 1;
         while(_loc2_ <= 10)
         {
            m_items.push(new MiniGameRankItem(m_mainView["fla_mcItem" + _loc2_] as MovieClip));
            _loc2_++;
         }
         m_mcMyRank = m_mainView["fla_mcMyRank"] as MovieClip;
         m_mcMyRank.stop();
         m_txtMyRank = new F_label(m_mainView["fla_txtMyRank"] as TextField);
         m_btnUpdate = new F_button(m_mainView["fla_btnUpdate"] as SimpleButton);
         m_btnUpdate.visible = false;
         m_btnView = m_mainView["fla_btnView"] as SimpleButton;
         m_btnView.visible = false;
         var _loc1_:MovieClip = m_mainView["fla_mcPageList"] as MovieClip;
         m_btnPrePage = _loc1_["fla_btnPrePage"] as SimpleButton;
         m_btnNextPage = _loc1_["fla_btnNextPage"] as SimpleButton;
         m_txtPageNum = new F_label(_loc1_["fla_txtPageNum"] as TextField);
      }
      
      private function requestRankList() : void
      {
         Send.requestMiniGameRank();
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         addAllListener();
         requestRankList();
      }
      
      private function addAllListener() : void
      {
         m_btnUpdate.addEventListener("click",onUpdate);
         m_btnView.addEventListener("click",onViewMyself);
         m_btnPrePage.addEventListener("click",onPrePage);
         m_btnNextPage.addEventListener("click",onNextPage);
      }
      
      private function onUpdate(param1:MouseEvent) : void
      {
         requestRankList();
      }
      
      private function showUpdateBtn() : void
      {
         m_btnUpdate.enabled = true;
         TweenControl.getInstance().removeTween(this);
      }
      
      private function onViewMyself(param1:MouseEvent) : void
      {
         if(m_myPage != m_curPage)
         {
            m_curPage = m_myPage;
            this.refreshPage();
         }
      }
      
      private function onPrePage(param1:MouseEvent) : void
      {
         if(m_curPage > 1)
         {
            m_curPage = m_curPage - 1;
            refreshPage();
         }
      }
      
      private function onNextPage(param1:MouseEvent) : void
      {
         if(m_curPage < m_maxPage)
         {
            m_curPage = m_curPage + 1;
            refreshPage();
         }
      }
      
      private function refreshPage() : void
      {
         var _loc1_:int = 0;
         m_txtPageNum.text = m_curPage + "/" + m_maxPage;
         _loc1_ = 0;
         while(_loc1_ < m_items.length)
         {
            m_items[_loc1_].data = m_module.getValue((m_curPage - 1) * m_items.length + _loc1_ + 1);
            _loc1_++;
         }
         if(m_myPage == 0 || m_myPage == m_curPage)
         {
            m_btnView.visible = false;
         }
         else
         {
            m_btnView.visible = true;
         }
      }
      
      public function refreshList() : void
      {
         var _loc2_:int = 0;
         m_maxPage = (m_module.getLength() - 1 + m_items.length) / m_items.length;
         if(m_maxPage == 0)
         {
            m_maxPage = 1;
         }
         if(m_curPage > m_maxPage)
         {
            m_curPage = m_maxPage;
         }
         var _loc1_:MiniGameRankData = m_module.myRank;
         if(!_loc1_)
         {
            m_txtMyRank.text = "榜外";
            m_mcMyRank.gotoAndStop(3);
            m_myPage = 0;
         }
         else
         {
            _loc2_ = _loc1_.rank;
            m_myPage = (_loc2_ + m_items.length - 1) / m_items.length;
            m_txtMyRank.text = _loc2_.toString();
            if(_loc2_ <= 3)
            {
               m_mcMyRank.gotoAndStop(1);
            }
            else
            {
               m_mcMyRank.gotoAndStop(2);
            }
         }
         refreshPage();
      }
      
      public function refresh(param1:int) : void
      {
         m_count += param1;
         if(m_count > 60000)
         {
            showUpdateBtn();
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
   }
}

