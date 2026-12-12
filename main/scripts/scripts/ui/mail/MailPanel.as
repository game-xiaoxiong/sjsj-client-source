package ui.mail
{
   import cfg.*;
   import control.*;
   import control.catchCat.CatchCatModule;
   import data.*;
   import data.mail.*;
   import flash.display.*;
   import flash.events.*;
   import flash.text.TextFormat;
   import ui.PopUpControl;
   import ui.base.*;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   import wx.collections.ArrayCollection;
   
   public class MailPanel extends F_window
   {
      
      private var m_mailDialog:MailDetailView;
      
      private var m_mailList:ArrayCollection;
      
      private var m_mailDetail:MovieClip;
      
      private var m_checkBtnVec:Vector.<F_button>;
      
      private var m_btnPrev:F_button;
      
      private var m_btnNext:F_button;
      
      private var m_btnDelete:F_button;
      
      private var m_btnReceive:F_button;
      
      private var m_pageNumLabel:F_label;
      
      private var m_checkBtnAll:F_button;
      
      private var m_curPage:int;
      
      private var m_totalPage:int;
      
      private var m_txtFormat1:TextFormat = new TextFormat();
      
      private var m_txtFormat2:TextFormat = new TextFormat();
      
      private var m_idx2idxArr:Array;
      
      private var m_deleteList:Array;
      
      private var m_isCheckClicked:Boolean;
      
      public function MailPanel()
      {
         m_txtFormat1.color = 39219;
         m_txtFormat1.bold = true;
         m_txtFormat1.font = "Arial";
         m_txtFormat1.size = 14;
         m_txtFormat2.color = 0;
         m_txtFormat2.bold = false;
         m_txtFormat2.font = "SimSun";
         m_txtFormat2.size = 14;
         initUI();
         super();
      }
      
      private function initUI() : void
      {
         var _loc3_:MovieClip = null;
         var _loc1_:F_button = null;
         var _loc2_:int = 0;
         GameData.g_mailData.addEventListener("currentMailChange",currentMail_changeHandler);
         m_mailDialog = new MailDetailView();
         m_mailDialog.move(100,30);
         m_checkBtnVec = new Vector.<F_button>();
         m_mainView = Global.g_ResourcesManager.getResForDisObj("fla_mcMailPanel") as MovieClip;
         m_checkBtnAll = new F_button(m_mainView.fla_chkAll);
         m_checkBtnAll.selected = false;
         m_checkBtnAll.addEventListener("click",onAllCheckBoxClicked);
         m_btnDelete = new F_button(m_mainView.fla_btnDelete);
         m_btnDelete.addEventListener("click",onBtnDeleteClicked);
         m_btnReceive = new F_button(m_mainView.fla_btnReceive);
         m_btnReceive.addEventListener("click",onBtnReceiveClicked);
         _loc2_ = 0;
         while(_loc2_ < 10)
         {
            _loc3_ = m_mainView["fla_mailItem" + _loc2_];
            _loc3_.buttonMode = true;
            _loc3_.addEventListener("click",onMailItemClicked);
            _loc3_.fla_txtType.mouseEnabled = false;
            _loc3_.fla_txtTitle.mouseEnabled = false;
            _loc3_.fla_txtDate.mouseEnabled = false;
            _loc3_.fla_bg.visible = false;
            _loc1_ = new F_button(_loc3_.fla_mcCheck);
            _loc1_.selected = false;
            _loc1_.addEventListener("click",onCheckBoxClicked);
            m_checkBtnVec.push(_loc1_);
            _loc2_++;
         }
         m_pageNumLabel = new F_label(m_mainView["fla_textPageNum"]);
         m_btnPrev = new F_button(m_mainView["fla_btnPrePage"]);
         m_btnNext = new F_button(m_mainView["fla_btnNextPage"]);
         CatchCatModule.getInstance().pushMovieClip(5,m_mainView["fla_mcCatchCatUmbrella"] as MovieClip);
         m_btnPrev.addEventListener("click",onBtnPrevClicked);
         m_btnNext.addEventListener("click",onBtnNextClicked);
      }
      
      private function currentMail_changeHandler(param1:Event) : void
      {
         var _loc2_:MailMessage = GameData.g_mailData.currentMail;
         if(m_mailDialog.mailMsg == null || _loc2_.id == m_mailDialog.mailMsg.id)
         {
            m_mailDialog.mailMsg = _loc2_;
         }
         if(!m_mailDialog.isPopUp)
         {
            m_mailDialog.show();
         }
      }
      
      public function onBtnPrevClicked(param1:MouseEvent) : void
      {
         if(m_curPage <= 1)
         {
            return;
         }
         m_curPage = m_curPage - 1;
         m_pageNumLabel.text = m_curPage + " / " + m_totalPage;
         update();
      }
      
      public function onBtnNextClicked(param1:MouseEvent) : void
      {
         if(m_curPage >= m_totalPage)
         {
            return;
         }
         m_curPage = m_curPage + 1;
         m_pageNumLabel.text = m_curPage + " / " + m_totalPage;
         update();
      }
      
      public function onAllCheckBoxClicked(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc5_:* = null;
         var _loc4_:int = 0;
         var _loc3_:F_button = param1.target as F_button;
         _loc3_.selected = !_loc3_.selected;
         if(_loc3_.selected == true)
         {
            _loc2_ = true;
         }
         else
         {
            _loc2_ = false;
         }
         m_deleteList = [];
         if(_loc2_)
         {
            _loc4_ = 0;
            while(_loc4_ < 10)
            {
               if(m_idx2idxArr[_loc4_] != null)
               {
                  m_deleteList.push(m_idx2idxArr[_loc4_]);
               }
               _loc4_++;
            }
         }
         updateCheckStatus();
      }
      
      private function updateCheckStatus() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < 10)
         {
            _loc1_ = m_deleteList.indexOf(m_idx2idxArr[_loc2_]);
            m_checkBtnVec[_loc2_].selected = _loc1_ != -1;
            _loc2_++;
         }
      }
      
      private function updateSelectStatus() : void
      {
         var _loc2_:MovieClip = null;
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 10)
         {
            _loc2_ = m_mainView["fla_mailItem" + _loc1_];
            _loc2_.fla_bg.visible = false;
            _loc1_++;
         }
      }
      
      private function onBtnDeleteClicked(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         if(m_deleteList.length == 0)
         {
            return;
         }
         var _loc3_:Array = [];
         _loc2_ = 0;
         _loc4_ = int(m_deleteList.length);
         while(_loc2_ < _loc4_)
         {
            _loc3_.push(m_mailList[m_deleteList[_loc2_]]);
            _loc2_++;
         }
         MailControl.getInstance().deleteMails(_loc3_);
      }
      
      private function onBtnReceiveClicked(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         if(m_deleteList.length == 0)
         {
            return;
         }
         var _loc3_:Array = [];
         _loc2_ = 0;
         _loc4_ = int(m_deleteList.length);
         while(_loc2_ < _loc4_)
         {
            _loc3_.push(m_mailList[m_deleteList[_loc2_]]);
            _loc2_++;
         }
         MailControl.getInstance().receiveMails(_loc3_);
      }
      
      public function clearDeleteList() : void
      {
         m_deleteList = [];
      }
      
      public function onMailItemClicked(param1:MouseEvent) : void
      {
         var _loc3_:int = 0;
         if(m_isCheckClicked)
         {
            m_isCheckClicked = false;
            return;
         }
         updateSelectStatus();
         var _loc4_:MovieClip = param1.currentTarget as MovieClip;
         _loc4_.fla_bg.visible = true;
         var _loc2_:int = -1;
         _loc3_ = 0;
         while(_loc3_ < 10)
         {
            if(m_mainView["fla_mailItem" + _loc3_] === _loc4_)
            {
               _loc2_ = int(m_idx2idxArr[_loc3_]);
               break;
            }
            _loc3_++;
         }
         m_mailDialog.mailMsg = m_mailList[_loc2_];
         MailControl.getInstance().getMailDetail(m_mailList[_loc2_]);
      }
      
      public function onCheckBoxClicked(param1:MouseEvent) : void
      {
         m_checkBtnAll.selected = false;
         m_isCheckClicked = true;
         var _loc3_:F_button = param1.target as F_button;
         var _loc4_:int = m_checkBtnVec.indexOf(_loc3_);
         var _loc2_:int = m_deleteList.indexOf(m_idx2idxArr[_loc4_]);
         _loc3_.selected = !_loc3_.selected;
         if(_loc3_.selected == true)
         {
            if(_loc2_ == -1)
            {
               m_deleteList.push(m_idx2idxArr[_loc4_]);
            }
         }
         else if(_loc2_ != -1)
         {
            m_deleteList.splice(_loc2_,1);
         }
      }
      
      private function hideAllItem() : void
      {
         var _loc2_:MovieClip = null;
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 10)
         {
            _loc2_ = m_mainView["fla_mailItem" + _loc1_];
            _loc2_.visible = false;
            m_checkBtnVec[_loc1_].selected = false;
            _loc1_++;
         }
      }
      
      override protected function measure() : void
      {
         measuredWidth = m_mainView.width;
         measuredHeight = m_mainView.height;
      }
      
      private function showItem(param1:MovieClip, param2:MailMessage) : void
      {
         if(param2.isRead)
         {
            param1.fla_txtType.defaultTextFormat = m_txtFormat2;
            param1.fla_txtTitle.defaultTextFormat = m_txtFormat2;
            param1.fla_txtDate.defaultTextFormat = m_txtFormat2;
         }
         else
         {
            param1.fla_txtType.defaultTextFormat = m_txtFormat1;
            param1.fla_txtTitle.defaultTextFormat = m_txtFormat1;
            param1.fla_txtDate.defaultTextFormat = m_txtFormat1;
         }
         param1.fla_txtType.text = param2.type == MailType.NORMAL ? "普通邮件" : "系统邮件";
         param1.fla_txtTitle.text = param2.subject;
         param1.fla_txtDate.text = param2.sendTime;
         param1.visible = true;
      }
      
      private function reset() : void
      {
         m_curPage = 1;
         m_totalPage = Math.ceil(m_mailList.length / 10);
         if(m_totalPage == 0)
         {
            m_totalPage = 1;
         }
         m_pageNumLabel.text = m_curPage + " / " + m_totalPage;
         update();
         updateSelectStatus();
      }
      
      private function update() : void
      {
         var _loc4_:MovieClip = null;
         var _loc3_:MailMessage = null;
         m_idx2idxArr = new Array(10);
         hideAllItem();
         m_btnPrev.enabled = m_curPage == 1 ? false : true;
         m_btnNext.enabled = m_curPage == m_totalPage ? false : true;
         var _loc1_:int = 0;
         var _loc2_:uint = (m_curPage - 1) * 10;
         while(_loc2_ < m_curPage * 10 && _loc2_ < m_mailList.length)
         {
            _loc3_ = m_mailList[_loc2_];
            m_idx2idxArr[_loc1_] = _loc2_;
            _loc4_ = m_mainView["fla_mailItem" + _loc1_];
            showItem(_loc4_,_loc3_);
            _loc2_++;
            _loc1_++;
         }
         updateCheckStatus();
      }
      
      public function get mailList() : ArrayCollection
      {
         return m_mailList;
      }
      
      public function set mailList(param1:ArrayCollection) : void
      {
         m_deleteList = [];
         m_mailList = param1;
         reset();
      }
      
      public function setHasNewMail(param1:Boolean) : void
      {
         m_mainView.fla_newMail.visible = param1;
      }
      
      public function clearSelectedAtInbox() : void
      {
         clearDeleteList();
      }
      
      override public function windowClose() : void
      {
         PopUpControl.removePopUp(this);
      }
   }
}

