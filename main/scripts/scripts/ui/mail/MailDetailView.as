package ui.mail
{
   import cfg.Global;
   import control.HintTextControl;
   import data.mail.MailMessage;
   import data.mail.MailType;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import func.fashionRoom.FashionDataControl;
   import net.protocol.mail.Send;
   import ui.PopUpControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.window.F_window;
   
   public class MailDetailView extends F_window
   {
      
      private var m_mailMsg:MailMessage;
      
      private var m_btnGet:F_button;
      
      private var m_btnBack:F_button;
      
      private var m_gridVec:Vector.<F_absGrid>;
      
      private var m_fashionNum:int;
      
      private var m_commonNum:int;
      
      public function MailDetailView()
      {
         initUI();
         super();
      }
      
      private function initUI() : void
      {
         var _loc1_:F_absGrid = null;
         var _loc2_:int = 0;
         m_mainView = Global.g_ResourcesManager.getResForDisObj("fla_mcMailDetail") as MovieClip;
         m_btnGet = new F_button(m_mainView.fla_btnGet);
         m_btnGet.addEventListener("click",onBtnGetClicked);
         m_btnGet.visible = false;
         m_btnBack = new F_button(m_mainView.fla_btnBack);
         m_btnBack.addEventListener("click",onBtnBackClicked);
         m_gridVec = new Vector.<F_absGrid>();
         _loc2_ = 1;
         while(_loc2_ <= 6)
         {
            _loc1_ = new F_absGrid(0,m_mainView["fla_icon0" + _loc2_]);
            m_gridVec.push(_loc1_);
            m_gridVec[_loc2_ - 1].visible = false;
            _loc2_++;
         }
      }
      
      override protected function measure() : void
      {
         measuredWidth = m_mainView.width;
         measuredHeight = m_mainView.height;
      }
      
      override public function windowClose() : void
      {
         var _loc1_:int = 0;
         PopUpControl.removePopUp(this);
         m_btnGet.visible = false;
         _loc1_ = 0;
         while(_loc1_ < 6)
         {
            m_gridVec[_loc1_].visible = false;
            _loc1_++;
         }
      }
      
      private function onBtnGetClicked(param1:MouseEvent) : void
      {
         if(FashionDataControl.getInstance().getEmptyStationCount() < m_fashionNum)
         {
            HintTextControl.getInstance().showMsgById(805);
         }
         else
         {
            Send.getRemitter(m_mailMsg.id);
         }
      }
      
      private function onBtnBackClicked(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         windowClose();
         m_btnGet.visible = false;
         _loc2_ = 0;
         while(_loc2_ < 6)
         {
            m_gridVec[_loc2_].visible = false;
            _loc2_++;
         }
      }
      
      public function get mailMsg() : MailMessage
      {
         return m_mailMsg;
      }
      
      public function set mailMsg(param1:MailMessage) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:PropBaseData = null;
         m_mailMsg = param1;
         m_mainView.fla_txtType.text = param1.type == MailType.NORMAL ? "普通邮件" : "系统邮件";
         m_mainView.fla_txtTitle.text = param1.subject;
         m_mainView.fla_txtContent.text = param1.body;
         m_mainView.fla_txtDate.text = "";
         m_mainView.fla_txtDateUnder.visible = false;
         if(param1.hasAttachments == true)
         {
            m_mainView.fla_txtDate.text = "请在" + param1.validateTime + "前领取";
            m_btnGet.visible = true;
            _loc3_ = 0;
            while(_loc3_ < 6)
            {
               m_gridVec[_loc3_].removeIcon();
               m_gridVec[_loc3_].visible = true;
               _loc3_++;
            }
         }
         m_commonNum = 0;
         m_fashionNum = 0;
         _loc3_ = 0;
         _loc4_ = int(param1.attachments.length);
         while(_loc3_ < _loc4_)
         {
            _loc2_ = param1.attachments[_loc3_];
            m_gridVec[_loc3_].addOrUpdateIcon(_loc2_);
            if(_loc2_.ItemKind1 == 1 && _loc2_.ItemKind2 != 16)
            {
               m_fashionNum = m_fashionNum + 1;
            }
            else
            {
               m_commonNum = m_commonNum + 1;
            }
            _loc3_++;
         }
      }
   }
}

