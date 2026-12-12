package ui.customerService
{
   import cfg.Global;
   import common.MaskWord;
   import data.DataChatMsg;
   import data.GameData;
   import data.customerService.CommonProblem;
   import data.customerService.ReplyContent;
   import flash.display.MovieClip;
   import flash.events.FocusEvent;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.events.TextEvent;
   import flash.text.TextField;
   import net.protocol.customerService.Send;
   import ui.customerService.base.InputText;
   import ui.customerService.base.QQInputText;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.button.F_tabBar;
   import uiComponent.group.F_itemGroup;
   import utils.DateManage;
   import wx.collections.ArrayCollection;
   import wx.core.UIComponent;
   import wx.events.ItemClickEvent;
   
   public class CustomerServicePanel extends UIComponent
   {
      
      private static const tip1:String = "<font color=\'#bb2288\'>有任何问题都可以问纯猫猫哦，在这里写下你的问题吧！</font>";
      
      private static const tip2:String = "<font color=\'#bb2288\'>如果在神将里发现了不妥的地方，请告诉纯猫猫哦。</font>";
      
      private static const tip3:String = "<font color=\'#bb2288\'>有什么好玩的想法请务必告诉猫猫哦！</font>";
      
      private var m_view:MovieClip;
      
      private var m_closeBtn:F_button;
      
      private var m_contentGroup:F_itemGroup;
      
      private var m_dataProvider:ArrayCollection;
      
      private var m_sendBtn:F_button;
      
      private var m_wirteInput:TextField;
      
      private var m_writeTxt:InputText;
      
      private var m_wordNumTxt:TextField;
      
      private var m_QQTxt:TextField;
      
      private var m_QQLimteTxt:QQInputText;
      
      private var contentArr:ArrayCollection;
      
      private var chatArr:ArrayCollection;
      
      private var m_opinions:F_itemGroup;
      
      private var time:Date;
      
      private var maskWord:MaskWord;
      
      private var m_chatPanel:MovieClip;
      
      private var m_chatBtn:F_button;
      
      private var m_chatCloseBtn:F_button;
      
      private var m_chats:F_itemGroup;
      
      private var m_tabBtns:F_tabBar;
      
      private var m_tabBtn:F_button;
      
      private var m_type:int;
      
      private var m_questionsBtn:F_button;
      
      private var regExp:RegExp = /[一-龥]/;
      
      private var m_label:TextField = new TextField();
      
      public function CustomerServicePanel()
      {
         super();
         hasMask = true;
      }
      
      override protected function createChildren() : void
      {
         var _loc2_:int = 0;
         var _loc3_:DataChatMsg = null;
         super.createChildren();
         contentArr = new ArrayCollection();
         chatArr = new ArrayCollection();
         time = DateManage.getInstance().getTime();
         maskWord = new MaskWord();
         m_view = Global.g_ResourcesManager.getResForDisObj("SJ_CustomService_Main") as MovieClip;
         addElement(m_view);
         m_closeBtn = new F_button(m_view["fla_btnClose"]);
         m_contentGroup = new F_itemGroup(m_view["fla_mcItmGrp"]);
         m_contentGroup.itemRenderer = new CustomerServiceData();
         m_contentGroup.dataGroupParent = m_view["fla_mcItmGrp"]["fla_mcOutputLayer"];
         m_opinions = new F_itemGroup(m_view["fla_mcOpinion"]);
         m_opinions.itemRenderer = new OpinionModel();
         initData();
         m_view["fla_mcOpinion"]["fla_mcScroll"].visible = false;
         m_sendBtn = new F_button(m_view["fla_btnSend"]);
         m_wirteInput = m_view["fla_textInput"];
         m_wirteInput.multiline = false;
         m_writeTxt = new InputText(m_wirteInput);
         m_writeTxt.limitChars = 150;
         m_writeTxt.text = "";
         m_writeTxt.restrict = "_|[]\\-{}｛｝《》＝＋——×＆<>=+()（）‘“”’;:\'\"<>/？、！@＠＃％－【】#￥%……&*，。!.,０-９ａ-ｚＡ-Ｚa-z0-9A-Z一-龥";
         m_wordNumTxt = m_view["fla_textLeft"];
         m_wordNumTxt.mouseEnabled = false;
         m_wordNumTxt.text = "150";
         m_writeTxt.leaveWordTxt = m_wordNumTxt;
         m_QQTxt = m_view["fla_textQQInput"];
         m_QQTxt.text = "写下你的QQ，我们能更好地帮助你解决问题";
         m_QQTxt.restrict = "0-9";
         m_QQTxt.maxChars = 15;
         m_QQLimteTxt = new QQInputText(m_QQTxt);
         m_chatPanel = m_view["fla_mcChat"];
         m_chatPanel.visible = false;
         m_chatCloseBtn = new F_button(m_chatPanel["fla_btnClose"]);
         m_chatCloseBtn.addEventListener("click",onCloseChatPanel);
         m_chatBtn = new F_button(m_view["fla_btnChatRecord"]);
         m_chatBtn.addEventListener("click",onChatPanel);
         m_chats = new F_itemGroup(m_chatPanel["fla_mcChatRecord"]);
         m_chats.dataGroupParent = m_chatPanel["fla_mcChatRecord"]["fla_mcOutputLayer"];
         m_chats.itemRenderer = new CustomerServiceData();
         m_chats.dataProvider = chatArr;
         m_tabBtns = new F_tabBar();
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            m_tabBtn = new F_button(m_view["fla_btnChange" + _loc2_.toString()]);
            m_tabBtn.name = "fla_btnChange" + _loc2_.toString();
            m_tabBtns.pushButton(m_tabBtn);
            _loc2_++;
         }
         var _loc1_:Array = ReplyContent.getInstance().replyContentArr;
         _loc2_ = 0;
         while(_loc2_ < _loc1_.length)
         {
            _loc3_ = new DataChatMsg();
            _loc3_.playerName = "<font color=\'#990000\' size=\'13px\'>纯猫猫</font>";
            _loc3_.msgStr = _loc1_[_loc2_][2];
            _loc3_.channelId = _loc1_[_loc2_][3];
            contentArr.addItem(_loc3_);
            m_contentGroup.dataProvider = contentArr;
            chatArr.addItem(_loc3_);
            m_chats.dataProvider = chatArr;
            _loc2_++;
         }
         _loc1_.length = 0;
         m_questionsBtn = new F_button(m_view["fla_mcQuerstions"]);
         m_questionsBtn.visible = false;
         initListener();
         openInit();
      }
      
      public function openInit() : void
      {
         Global.g_Stage.addEventListener("keyUp",onKeyDown);
         m_wirteInput.addEventListener("focusIn",onFocusIn);
         m_QQTxt.addEventListener("focusIn",onFocusInQQ);
         m_contentGroup.addEventListener("link",onTextLinkHandler);
         onTabBarClickHandler(null);
      }
      
      private function onKeyDown(param1:KeyboardEvent) : void
      {
         PromptControl.getInstance().debugText("test");
         if(param1.keyCode != 13)
         {
            return;
         }
         onSendMsg(null);
         stage.focus = m_wirteInput;
      }
      
      private function onChatPanel(param1:MouseEvent) : void
      {
         if(m_chatPanel.visible)
         {
            m_chatPanel.visible = false;
         }
         else
         {
            m_chatPanel.visible = true;
         }
      }
      
      private function onCloseChatPanel(param1:MouseEvent) : void
      {
         m_chatPanel.visible = false;
      }
      
      private function initData() : void
      {
         var _loc2_:XML = null;
         var _loc4_:CommonProblem = null;
         var _loc5_:XML = Global.g_ResourcesManager.getResXML("CustomerService");
         var _loc3_:XMLList = _loc5_..item;
         var _loc1_:ArrayCollection = new ArrayCollection();
         for each(_loc2_ in _loc3_)
         {
            _loc4_ = new CommonProblem();
            _loc4_.id = _loc2_.@id;
            _loc4_.title = _loc2_.@title;
            _loc4_.answer = _loc2_.@answer;
            _loc1_.addItem(_loc4_);
         }
         m_opinions.dataProvider = _loc1_;
      }
      
      private function initListener() : void
      {
         m_closeBtn.addEventListener("click",onClosePanel);
         m_sendBtn.addEventListener("click",onSendMsg);
         m_contentGroup.addEventListener("itemClick",onScroll);
         m_tabBtns.addEventListener("itemClick",onTabBarClickHandler);
         m_tabBtns.selectIndex = 1;
      }
      
      private function onFocusIn(param1:FocusEvent) : void
      {
         m_writeTxt.text = "";
         m_wordNumTxt.text = "150";
      }
      
      private function onFocusInQQ(param1:FocusEvent) : void
      {
         m_QQTxt.text = "";
      }
      
      private function onTabBarClickHandler(param1:ItemClickEvent) : void
      {
         m_wordNumTxt.text = "150";
         m_QQTxt.text = "写下你的QQ，我们能更好地帮助你解决问题";
         switch(m_tabBtns.curTabName)
         {
            case "fla_btnChange0":
               m_writeTxt.htmlText = "<font color=\'#bb2288\'>有任何问题都可以问纯猫猫哦，在这里写下你的问题吧！</font>";
               m_type = 1;
               break;
            case "fla_btnChange1":
               m_writeTxt.htmlText = "<font color=\'#bb2288\'>如果在神将里发现了不妥的地方，请告诉纯猫猫哦。</font>";
               m_type = 2;
               break;
            case "fla_btnChange2":
               m_writeTxt.htmlText = "<font color=\'#bb2288\'>有什么好玩的想法请务必告诉猫猫哦！</font>";
               m_type = 3;
         }
      }
      
      private function onScroll(param1:ItemClickEvent) : void
      {
      }
      
      private function onSendMsg(param1:MouseEvent) : void
      {
         var _loc2_:DataChatMsg = null;
         if(m_writeTxt.text.length <= 0 || m_writeTxt.text == "有任何问题都可以问纯猫猫哦，在这里写下你的问题吧！" || m_writeTxt.text == "如果在神将里发现了不妥的地方，请告诉纯猫猫哦。" || m_writeTxt.text == "有什么好玩的想法请务必告诉猫猫哦！" || m_writeTxt.text == "亲爱的小武将，请写下你的问题纯猫猫才知道如何回复哦。")
         {
            _loc2_ = new DataChatMsg();
            _loc2_.playerName = "<font color=\'#990000\' size=\'13px\'>纯猫猫</font>";
            _loc2_.msgStr = "<font color=\'#FF0000\' size=\'13px\'>  亲爱的小武将，请写下你的问题纯猫猫才知道如何回复哦。</font>";
            CustomerServiceControl.getInstance().addContent(_loc2_);
            return;
         }
         if(m_writeTxt.text.length < 3)
         {
            PromptControl.getInstance().autoDestroyText("请最少输入3个字");
            m_wirteInput.removeEventListener("focusIn",onFocusIn);
            return;
         }
         var _loc3_:DataChatMsg = new DataChatMsg();
         var _loc5_:DataChatMsg = new DataChatMsg();
         var _loc6_:Boolean = false;
         _loc3_.msgStr = m_writeTxt.text;
         if(m_QQTxt.text == "写下你的QQ，我们能更好地帮助你解决问题")
         {
            m_QQTxt.text = "";
         }
         var _loc4_:String = time.hours + ":" + time.minutes + ":" + time.seconds;
         _loc3_.playerName = "<font color=\'#0033FF\' size=\'13px\'>" + GameData.me.name + ": " + _loc4_ + "</font>";
         _loc3_.msgStr = maskWord.KeyWord(_loc3_.msgStr);
         if(_loc3_.msgStr == "*" && m_writeTxt.text.length > 2)
         {
            _loc5_.playerName = "<font color=\'#990000\' size=\'13px\'>纯猫猫</font>";
            _loc5_.msgStr = "<font color=\'#FF0000\' size=\'13px\'> 亲爱的小武将，如果有任何问题或建议请详细描述，这样猫猫才能帮到你哦</font>";
            _loc6_ = true;
         }
         else if(_loc3_.msgStr.length < 2)
         {
            _loc5_.playerName = "<font color=\'#990000\' size=\'13px\'>纯猫猫</font>";
            _loc5_.msgStr = "<font color=\'#FF0000\' size=\'13px\'> 亲爱的小武将，请一次性完整清楚地描述你的问题，这样猫猫才知道你的问题或想法哦！</font>";
            _loc6_ = true;
         }
         else if(_loc3_.msgStr == "你好" || _loc3_.msgStr == "纯猫猫" || _loc3_.msgStr.toLowerCase() == "hello" || _loc3_.msgStr.toLowerCase() == "hi")
         {
            _loc5_.playerName = "<font color=\'#990000\' size=\'13px\'>纯猫猫</font>";
            _loc5_.msgStr = "<font color=\'#FF0000\' size=\'13px\'> 你好，猫猫在此！O(∩_∩)O请一次性完整地描述你的问题，这样猫猫才知道你的问题或想法哦！</font>";
            _loc6_ = true;
         }
         else if(!m_writeTxt.hasChinese)
         {
            _loc5_.playerName = "<font color=\'#990000\' size=\'13px\'>纯猫猫</font>";
            _loc5_.msgStr = "<font color=\'#FF0000\' size=\'13px\'> o(∩_∩)o请不要发送火星文。一次性完整清楚地描述你的问题，这样猫猫才知道你的问题或想法哦！</font>";
            m_writeTxt.hasChinese = false;
            _loc6_ = true;
         }
         else
         {
            Send.sendChatContent(m_type,m_writeTxt.text,m_QQTxt.text);
            _loc3_.msgStr = _loc3_.msgStr + "\n<font color=\'#FF0000\' size=\'13px\'>  你的" + "问题已发送，纯猫猫会在1到2个工作日内回复 ，请耐心等待。</font>";
         }
         contentArr.addItem(_loc3_);
         m_contentGroup.dataProvider = contentArr;
         chatArr.addItem(_loc3_);
         m_chats.dataProvider = chatArr;
         if(_loc6_)
         {
            CustomerServiceControl.getInstance().addContent(_loc5_);
         }
         m_writeTxt.text = "";
         m_wordNumTxt.text = "150";
         m_QQTxt.text = "";
      }
      
      private function onClosePanel(param1:MouseEvent) : void
      {
         CustomerServiceControl.getInstance().closePanel();
      }
      
      override public function destroy() : void
      {
         super.destroy();
         onCloseChatPanel(null);
         contentArr.removeAllItem();
         m_contentGroup.clearData();
         Global.g_Stage.removeEventListener("keyUp",onKeyDown);
         m_wirteInput.removeEventListener("focusIn",onFocusIn);
         m_QQTxt.removeEventListener("focusIn",onFocusInQQ);
         m_contentGroup.removeEventListener("link",onTextLinkHandler);
      }
      
      public function setProdata(param1:DataChatMsg) : void
      {
         contentArr.addItem(param1);
         m_contentGroup.dataProvider = contentArr;
         chatArr.addItem(param1);
         m_chats.dataProvider = chatArr;
      }
      
      private function onTextLinkHandler(param1:TextEvent) : void
      {
         var _loc2_:Array = param1.text.split(/,/);
         var _loc3_:int = int(_loc2_[1]);
         switch(_loc2_[0])
         {
            case "usefull":
               PromptControl.getInstance().debugText("有帮助");
               Send.sendReplyMark(_loc3_,1,String(_loc2_[2]));
               onDelHelp(_loc3_);
               break;
            case "nusefull":
               PromptControl.getInstance().debugText("没帮助");
               Send.sendReplyMark(_loc3_,1,String(_loc2_[2]));
               onShowAuto();
               onDelHelp(_loc3_);
         }
      }
      
      private function onDelHelp(param1:int) : void
      {
         var _loc2_:int = 0;
         var _loc4_:DataChatMsg = null;
         if(m_contentGroup == null)
         {
            return;
         }
         var _loc3_:int = int(contentArr.length);
         _loc2_ = 0;
         while(_loc2_ < _loc3_)
         {
            _loc4_ = contentArr.getItemAt(_loc2_) as DataChatMsg;
            if(_loc4_ && _loc4_.channelId == param1)
            {
               m_label.htmlText = _loc4_.msgStr;
               _loc4_.msgStr = m_label.text;
               m_contentGroup.dataProvider = contentArr;
               return;
            }
            _loc2_++;
         }
      }
      
      private function onShowAuto() : void
      {
         var _loc1_:DataChatMsg = new DataChatMsg();
         _loc1_.playerName = "<font color=\'#990000\' size=\'13px\'>纯猫猫</font>";
         _loc1_.msgStr = "<font color=\'#FF0000\' size=\'13px\'>非常抱歉，您反馈的问题纯猫猫没有理解含义，您可以再重新组织一下吗？如果纯猫猫多次解答不到您的问题，建议联系一下在线客服详细描述哦。</font>";
         CustomerServiceControl.getInstance().addContent(_loc1_);
      }
   }
}

