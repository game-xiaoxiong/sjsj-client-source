package func.handBook.ui.soulHall
{
   import cfg.Global;
   import control.HintTextControl;
   import control.gp.GPControl;
   import data.GameData;
   import data.soul.SoulSlotXmlData;
   import data.vip.VipEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.handBook.HandBookModule;
   import func.handBook.ui.soulCollect.HandBookCollectControl;
   import func.handBook.ui.soulCollect.HandBookCollectData;
   import func.handBook.ui.soulCollect.HandBookSoulSlot;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.button.F_tabBar;
   import uiComponent.text.F_label;
   import uiComponent.text.F_playerName;
   import uiComponent.window.F_window;
   import wx.events.ItemClickEvent;
   
   public class HandBookHallChoose extends F_window
   {
      
      private static const ITEM_NUM:int = 5;
      
      private var m_playerName:F_playerName;
      
      private var m_tabBar:F_tabBar;
      
      private var m_btnPageUp:F_button;
      
      private var m_btnPageDown:F_button;
      
      private var m_textPage:F_label;
      
      private var m_textGainNum:F_label;
      
      private var m_soulSlotVec:Vector.<HandBookSoulSlot>;
      
      private var m_curPage:int;
      
      private var m_maxPage:int;
      
      private var m_nation:int;
      
      private var m_dataControl:HandBookCollectControl;
      
      public function HandBookHallChoose()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         m_barType = 2;
         m_resourceList = ["HandBookPanel"];
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("Fla_ChooseShowSoul_Mc") as MovieClip;
         initName();
         super.createChildren();
         addAllListener();
         refresh();
      }
      
      private function initName() : void
      {
         var _loc1_:int = 0;
         var _loc2_:HandBookSoulSlot = null;
         m_dataControl = HandBookCollectControl.getInstance();
         m_playerName = new F_playerName(m_mainView["fla_textPlayerName"] as TextField);
         m_playerName.showFrame = true;
         m_playerName.update(GameData.me);
         m_tabBar = new F_tabBar();
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnAll"] as SimpleButton);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnCountry2"] as SimpleButton);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnCountry1"] as SimpleButton);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnCountry3"] as SimpleButton);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnCountry4"] as SimpleButton);
         m_tabBar.selectIndex = 1;
         m_btnPageUp = new F_button(m_mainView["fla_mcPage"]["fla_btnPageUp"] as SimpleButton);
         m_btnPageDown = new F_button(m_mainView["fla_mcPage"]["fla_btnPageDown"] as SimpleButton);
         m_textPage = new F_label(m_mainView["fla_mcPage"]["fla_textPage"] as TextField);
         m_textGainNum = new F_label(m_mainView["Fla_textGainNum"] as TextField);
         m_soulSlotVec = new Vector.<HandBookSoulSlot>();
         _loc1_ = 0;
         while(_loc1_ < 5)
         {
            _loc2_ = new HandBookSoulSlot(m_mainView["fla_mcSoulSlot" + (_loc1_ + 1)] as MovieClip);
            m_soulSlotVec.push(_loc2_);
            _loc1_++;
         }
         m_curPage = 1;
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         addAllListener();
         refresh();
      }
      
      override public function hide() : void
      {
         super.hide();
         if(!m_loadCompleted)
         {
            return;
         }
         removeAllListener();
      }
      
      public function refresh(param1:int = 0) : void
      {
         m_dataControl.sortHallChooseData();
         var _loc2_:int = m_dataControl.getOwnByNation(m_nation);
         var _loc3_:int = m_dataControl.getLengthByNation(m_nation);
         m_textGainNum.htmlText = "<font color=\'#FF0000\'>" + _loc2_ + "</font>/" + _loc3_;
         m_maxPage = (_loc3_ + 5 - 1) / 5;
         if(m_maxPage <= 0)
         {
            m_maxPage = 1;
         }
         m_curPage = checkPage(param1);
         refreshPage();
      }
      
      private function checkPage(param1:int) : int
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:HandBookCollectData = null;
         if(param1 == 0)
         {
            return 1;
         }
         _loc3_ = 0;
         while(_loc3_ < m_maxPage)
         {
            _loc4_ = 0;
            while(_loc4_ < 5)
            {
               _loc2_ = m_dataControl.getHallChooseDataByNationAndIndex(m_nation,_loc3_ * 5 + _loc4_);
               if(_loc2_.itemId == param1)
               {
                  return _loc3_ + 1;
               }
               _loc4_++;
            }
            _loc3_++;
         }
         return 1;
      }
      
      private function refreshPage() : void
      {
         var _loc2_:int = 0;
         var _loc1_:HandBookCollectData = null;
         m_textPage.text = m_curPage + "/" + m_maxPage;
         _loc2_ = 0;
         while(_loc2_ < 5)
         {
            _loc1_ = m_dataControl.getHallChooseDataByNationAndIndex(m_nation,(m_curPage - 1) * 5 + _loc2_);
            m_soulSlotVec[_loc2_].update(_loc1_);
            if(_loc1_ && _loc1_.specId != null)
            {
               m_soulSlotVec[_loc2_].enabled = true;
               m_soulSlotVec[_loc2_].onShow = HandBookHallControl.getInstance().checkSoul(_loc1_.itemId);
            }
            else
            {
               m_soulSlotVec[_loc2_].enabled = false;
               m_soulSlotVec[_loc2_].onShow = false;
            }
            _loc2_++;
         }
      }
      
      public function addAllListener() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 5)
         {
            m_soulSlotVec[_loc1_].addEventListener("click",onClickHandler);
            _loc1_++;
         }
         m_tabBar.addEventListener("itemClick",onItemClick);
         m_btnPageUp.addEventListener("click",onPageUp);
         m_btnPageDown.addEventListener("click",onPageDown);
      }
      
      public function removeAllListener() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 5)
         {
            m_soulSlotVec[_loc1_].removeEventListener("click",onClickHandler);
            _loc1_++;
         }
         m_tabBar.removeEventListener("itemClick",onItemClick);
         m_btnPageUp.removeEventListener("click",onPageUp);
         m_btnPageDown.removeEventListener("click",onPageDown);
      }
      
      private function onGainGP() : void
      {
         Global.g_LocalEvents.dispatchEvent(new VipEvent("TO_BECOME_GP_EVENT"));
      }
      
      private function onClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:HandBookCollectData = (param1.target as HandBookSoulSlot).getData() as HandBookCollectData;
         if(!_loc2_)
         {
            return;
         }
         var _loc3_:SoulSlotXmlData = GameData.g_soulKeyBox.getValue(_loc2_.itemId);
         if(_loc3_.isGPSoul && GPControl.getInstance().myGPData.vipStatus != 1)
         {
            HintTextControl.getInstance().showMsgById(711,onGainGP);
            return;
         }
         if(_loc2_.specId != null)
         {
            if(HandBookHallControl.getInstance().chooseSoul(_loc2_.itemId))
            {
               chooseSoulSuccess();
            }
            else
            {
               PromptControl.getInstance().autoDestroyText("耀武厅里已经有这个武魂了");
            }
         }
         else
         {
            HandBookCollectControl.getInstance().chooseSoul(_loc2_.itemId);
            HandBookModule.getInstance().openSoulInfoPanel();
         }
      }
      
      private function chooseSoulSuccess() : void
      {
         this.hide();
         HandBookModule.getInstance().refreshPanel(1);
      }
      
      private function onPageUp(param1:MouseEvent) : void
      {
         if(m_curPage > 1)
         {
            m_curPage = m_curPage - 1;
            refreshPage();
         }
      }
      
      private function onPageDown(param1:MouseEvent) : void
      {
         if(m_curPage < m_maxPage)
         {
            m_curPage = m_curPage + 1;
            refreshPage();
         }
      }
      
      public function switchTab(param1:int) : void
      {
         if(param1 != m_tabBar.selectIndex)
         {
            m_tabBar.setSelectIndexWithoutDispatchEvent(param1);
         }
         m_nation = param1 - 1;
         refresh();
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         this.switchTab(param1.index);
      }
   }
}

