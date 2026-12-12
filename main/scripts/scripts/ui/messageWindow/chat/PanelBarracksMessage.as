package ui.messageWindow.chat
{
   import cfg.Global;
   import data.DataChatMsg;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.barracks.godCamp.GodCampBuildingData;
   import func.barracks.godCamp.GodCampControl;
   import net.protocol.chat.Send;
   import ui.prompt.PromptControl;
   import uiComponent.text.F_label;
   import utils.DateManage;
   
   public class PanelBarracksMessage extends PanelMessage
   {
      
      private var m_txtAnnounceMent:F_label;
      
      private var m_txtBarracksName:F_label;
      
      private var m_items:Vector.<MemItemBarracksMessage>;
      
      private var m_memScroll:MovieClip;
      
      private var m_lastTime:Number;
      
      public function PanelBarracksMessage()
      {
         super();
      }
      
      override protected function initOtherUI() : void
      {
         var _loc1_:int = 0;
         m_txtBarracksName = new F_label(m_mainView["fla_txtBarracksName"] as TextField);
         m_txtAnnounceMent = new F_label(m_mainView["fla_textAnnounceMent"] as TextField);
         m_memScroll = m_mainView["fla_mcMemberGroup"]["fla_mcScroll"] as MovieClip;
         m_memScroll.visible = false;
         m_items = new Vector.<MemItemBarracksMessage>();
         _loc1_ = 0;
         while(_loc1_ < 7)
         {
            m_items.push(new MemItemBarracksMessage(m_mainView["fla_mcItem" + _loc1_] as MovieClip));
            _loc1_++;
         }
      }
      
      override protected function initOther() : void
      {
         var _loc2_:int = 0;
         var _loc1_:GodCampBuildingData = GodCampControl.getInstance().godCampFuncData;
         var _loc3_:String = _loc1_.godCampName;
         m_txtBarracksName.text = _loc3_;
         m_items[0].resetData(_loc1_.generalMemberData);
         m_items[0].addEventListener();
         _loc2_ = 0;
         while(_loc2_ < 6)
         {
            if(_loc2_ >= _loc1_.memberPlayerVec.length)
            {
               m_items[_loc2_ + 1].resetData(null);
               m_items[_loc2_ + 1].addEventListener();
            }
            else
            {
               m_items[_loc2_ + 1].resetData(_loc1_.memberPlayerVec[_loc2_]);
               m_items[_loc2_ + 1].addEventListener();
            }
            _loc2_++;
         }
      }
      
      override protected function removeOtherListener() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 7)
         {
            m_items[_loc1_].removeEventListener();
            _loc1_++;
         }
      }
      
      override protected function addOtherListener() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 7)
         {
            m_items[_loc1_].addEventListener();
            _loc1_++;
         }
      }
      
      override protected function sendMessage(param1:DataChatMsg) : void
      {
         var _loc2_:int = GodCampControl.getInstance().godCampFuncData.myMemberData.godCampId;
         var _loc3_:String = param1.msgStr;
         Send.sendOrbmentMessage(_loc2_,_loc3_);
      }
      
      override protected function initUI() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("Fla_ChatPanel_Mc") as MovieClip;
         super.initUI();
      }
      
      override protected function onSendMsgHandler(param1:MouseEvent) : void
      {
         var _loc2_:Number = Number(DateManage.getInstance().getTime().time);
         if(_loc2_ - m_lastTime < 1000)
         {
            PromptControl.getInstance().autoDestroyText("您说话速度太快了");
            return;
         }
         m_lastTime = _loc2_;
         super.onSendMsgHandler(param1);
      }
   }
}

