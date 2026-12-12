package debuge
{
   import cfg.Global;
   import common.php_interface.JsUtil;
   import cookie.CacheData;
   import data.PlatformAuthData;
   import data.ServerList;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.external.ExternalInterface;
   import flash.filters.GlowFilter;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.system.System;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import module.AbsModule;
   import ui.base.XyTextButton;
   import ui.base.XyTextInput;
   import uiComponent.button.F_tabBar;
   import uiComponent.text.F_label;
   import utils.SharedUtilRoot;
   import wx.core.UIComponent;
   import wx.events.ItemClickEvent;
   
   public class DebugLoginSelect extends AbsModule
   {
      
      private static var m_instance:DebugLoginSelect;
      
      public static var autoSelect:Boolean = true;
      
      private var m_list:MovieClip;
      
      private var m_xmlName:Array;
      
      private var m_xmlList:Array;
      
      private var m_panel:UIComponent;
      
      private var m_tabBar:F_tabBar;
      
      private var m_urlLoader:URLLoader;
      
      private var m_serverName:Vector.<F_label>;
      
      private var m_serverNameArr:Array;
      
      private var m_listUserInfo:MovieClip;
      
      private var m_tabBarUserInfo:F_tabBar;
      
      private var m_arrUserInfo:Array;
      
      private var m_vecUserName:Vector.<F_label>;
      
      private var m_textUserInfo:XyTextInput;
      
      private var m_btnUserInfo:XyTextButton;
      
      private var m_curSelectUserInfo:String = "";
      
      private var m_btnSaveCurUserInfo:XyTextButton;
      
      private var m_btnClearAll:XyTextButton;
      
      private var m_textServer:TextField;
      
      private var m_textUser:TextField;
      
      private var m_textNotice:TextField;
      
      public function DebugLoginSelect()
      {
         super();
      }
      
      public static function getInstance() : DebugLoginSelect
      {
         if(!m_instance)
         {
            m_instance = new DebugLoginSelect();
         }
         return m_instance;
      }
      
      override public function init() : void
      {
         super.init();
         loadSwf("Debug_Login");
         m_xmlName = ["server.xml.svn","server_chenzhuo.xml","server_liangjuntu.xml","server_getao.xml","server_8087.xml","server_sjsj.xml"];
         m_serverNameArr = ["测试服","陈卓","梁骏图","倩芳","8087","外网"];
         m_xmlList = [];
         m_textUserInfo = new XyTextInput();
         m_textUserInfo.fontColor = 16777215;
         m_textUserInfo.textField.background = true;
         m_textUserInfo.textField.backgroundColor = 16711935;
         m_textUserInfo.setActualSize(440,20);
         m_textUserInfo.x = 0;
         m_textUserInfo.y = -30;
         m_textUserInfo.addEventListener("click",onTextMouseClicked);
         m_btnUserInfo = new XyTextButton();
         m_btnUserInfo.labelText = "保存指定";
         m_btnUserInfo.x = m_textUserInfo.width + 20;
         m_btnUserInfo.y = -30;
         m_btnUserInfo.addEventListener("click",onBtnSaveClicked);
         m_btnSaveCurUserInfo = new XyTextButton();
         m_btnSaveCurUserInfo.labelText = "保存当前";
         m_btnSaveCurUserInfo.x = m_btnUserInfo.x + m_btnUserInfo.width + 20;
         m_btnSaveCurUserInfo.y = -30;
         m_btnSaveCurUserInfo.addEventListener("click",onBtnSaveCurClicked);
         m_btnClearAll = new XyTextButton();
         m_btnClearAll.labelText = "全部清除";
         m_btnClearAll.x = m_btnSaveCurUserInfo.x + m_btnSaveCurUserInfo.width + 20;
         m_btnClearAll.y = -30;
         m_btnClearAll.addEventListener("click",onBtnClearAllCliecked);
         m_tabBarUserInfo = new F_tabBar();
         m_textServer = new TextField();
         m_textServer.text = "登陆服务器列表";
         m_textServer.x = 35;
         m_textServer.y = -2;
         m_textServer.mouseEnabled = false;
         m_textUser = new TextField();
         m_textUser.text = "账户信息列表";
         m_textUser.x = 205;
         m_textUser.y = -2;
         m_textUser.mouseEnabled = false;
         var _loc1_:TextFormat = new TextFormat();
         _loc1_.color = 16777215;
         m_textNotice = new TextField();
         m_textNotice.defaultTextFormat = _loc1_;
         m_textNotice.htmlText = "<font size=\'24\'>使用帮助</font>\n正常情况下，直接选择“登陆服务器”即可，如果选择指定账户登陆，择先选择“账户信息列表”，在选择登陆服务器。\n\n保存指定：保存指定的登陆账户。\n保存当前：保存当前登陆账户。\n全部清除：清除所有保存的账户信息。\n\n关于如何获得账户信息：登陆指定账户到达本页，复制浏览器地址栏的URL，截取账户信息。例如：uid=830149777&time=1371710177731&username=gdutest02&fcm=1&show=1&sig=2981ddc82611899004a7e365781d9d4a\n\ntips: 每当选择一个账号，该账号的信息会复制到剪贴板，如果别人要使用你的账号，可以直接发这个信息给他。";
         m_textNotice.x = 435;
         m_textNotice.y = 30;
         m_textNotice.width = 400;
         m_textNotice.height = 400;
         m_textNotice.wordWrap = true;
         m_textNotice.mouseEnabled = false;
      }
      
      private function onTextMouseClicked(param1:Event) : void
      {
         m_textUserInfo.setSelection(0,m_textUserInfo.text.length);
      }
      
      private function onBtnSaveClicked(param1:Event) : void
      {
         doSaveUerInfo(m_textUserInfo.text);
      }
      
      private function onBtnSaveCurClicked(param1:Event) : void
      {
         var _loc2_:String = null;
         try
         {
            _loc2_ = ExternalInterface.call("window.location.search.substring",1);
            doSaveUerInfo(_loc2_);
         }
         catch(error:Error)
         {
            trace(error.message);
         }
      }
      
      private function doSetText(param1:String) : void
      {
         m_textUserInfo.text = param1;
      }
      
      private function doSaveUerInfo(param1:String) : void
      {
         if(param1.length < 80)
         {
            doSetText("出错：输入信息少于80字符，格式不对！");
            return;
         }
         var _loc2_:int = int(SharedUtilRoot.writeDebugUserInfo(param1));
         switch(_loc2_)
         {
            case 0:
               doSetText("成功：信息已经保存！");
               break;
            case 1:
               doSetText("出错：输入的信息已经存在，不必重复输入！");
         }
         updateUserInfoPanel();
      }
      
      private function onBtnClearAllCliecked(param1:Event) : void
      {
         doSetText("成功：信息已经全部清除！");
         SharedUtilRoot.writeDebugUserInfo("clear_all");
         updateUserInfoPanel();
      }
      
      private function onUserNameChange(param1:ItemClickEvent) : void
      {
         m_curSelectUserInfo = m_arrUserInfo[m_tabBarUserInfo.selectIndex - 1];
         System.setClipboard(m_curSelectUserInfo);
      }
      
      private function updateUserInfoPanel() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Object = null;
         m_arrUserInfo = SharedUtilRoot.readDebugUserInfo();
         _loc2_ = 1;
         while(_loc2_ <= 6)
         {
            if(_loc2_ > m_arrUserInfo.length)
            {
               m_listUserInfo["fla_btnSelcte" + _loc2_.toString()].visible = false;
               m_vecUserName[_loc2_ - 1].text = "没配置";
            }
            else
            {
               m_listUserInfo["fla_btnSelcte" + _loc2_.toString()].visible = true;
               _loc1_ = JsUtil.getUrlParamsObject(m_arrUserInfo[_loc2_ - 1]);
               m_vecUserName[_loc2_ - 1].text = _loc1_.username;
            }
            _loc2_++;
         }
      }
      
      override public function onloadingCompleted() : void
      {
         super.onloadingCompleted();
         var _loc1_:int = 0;
         m_list = Global.g_ResourcesManager.getResForDisObj("SJ_Debug_LoginSelectView") as MovieClip;
         m_list.filters = [new GlowFilter(16770048,1,10,10,5,3)];
         m_panel = new UIComponent();
         m_panel.addElement(m_list);
         m_panel.addElement(m_textServer);
         if(!autoSelect)
         {
            m_listUserInfo = Global.g_ResourcesManager.getResForDisObj("SJ_Debug_LoginSelectView") as MovieClip;
            m_listUserInfo.x = m_list.width + 20;
            m_panel.addElement(m_listUserInfo);
            m_panel.addElement(m_textUserInfo);
            m_panel.addElement(m_btnUserInfo);
            m_panel.addElement(m_textUser);
            m_panel.addElement(m_btnClearAll);
            m_panel.addElement(m_btnSaveCurUserInfo);
            m_panel.addElement(m_textNotice);
            m_vecUserName = new Vector.<F_label>();
            _loc1_ = 1;
            while(_loc1_ <= 6)
            {
               m_tabBarUserInfo.pushSimpleBtn(m_listUserInfo["fla_btnSelcte" + _loc1_.toString()]);
               m_tabBarUserInfo.addEventListener("itemClick",onUserNameChange);
               m_vecUserName.push(new F_label(m_listUserInfo["fla_textServer" + _loc1_.toString()]));
               m_listUserInfo["fla_btnSelcte" + _loc1_.toString()].visible = false;
               m_vecUserName[_loc1_ - 1].text = "没配置";
               _loc1_++;
            }
            updateUserInfoPanel();
         }
         m_tabBar = new F_tabBar();
         m_serverName = new Vector.<F_label>();
         _loc1_ = 1;
         while(_loc1_ <= m_serverNameArr.length)
         {
            m_tabBar.pushSimpleBtn(m_list["fla_btnSelcte" + _loc1_.toString()]);
            m_tabBar.addEventListener("itemClick",onLoginServerChange);
            m_serverName.push(new F_label(m_list["fla_textServer" + _loc1_.toString()]));
            m_serverName[_loc1_ - 1].text = m_serverNameArr[_loc1_ - 1];
            _loc1_++;
         }
         startLoadingXml();
      }
      
      private function startLoadingXml(param1:Event = null) : void
      {
         if(param1 != null)
         {
            m_xmlList.push(param1.target.data);
         }
         if(m_xmlName.length == 0)
         {
            onAllCompleted();
            return;
         }
         m_urlLoader = new URLLoader();
         m_urlLoader.addEventListener("complete",startLoadingXml);
         m_urlLoader.addEventListener("ioError",loadServerXmlFaild);
         m_urlLoader.load(new URLRequest("resource/cfg/" + m_xmlName.shift() + "?v=" + Math.random()));
      }
      
      private function loadServerXmlFaild(param1:IOErrorEvent) : void
      {
         trace("加载资源失败，名字：",param1.text);
         m_xmlList.push(null);
         m_list["fla_btnSelcte" + m_xmlList.length].visible = false;
         m_serverName[m_xmlList.length - 1].text += "没配置";
         this.startLoadingXml(null);
      }
      
      private function onLoginServerChange(param1:ItemClickEvent) : void
      {
         var _loc2_:Object = null;
         if(!autoSelect)
         {
            _loc2_ = JsUtil.getUrlParamsObject(m_curSelectUserInfo);
            if(_loc2_.hasOwnProperty("uid") && _loc2_.uid != 0)
            {
               PlatformAuthData.uid = int(_loc2_.uid);
               PlatformAuthData.username = _loc2_.username;
               PlatformAuthData.time = Number(_loc2_.time);
               PlatformAuthData.fcm = int(_loc2_.fcm);
               PlatformAuthData.show = int(_loc2_.show);
               PlatformAuthData.sig = _loc2_.sig;
               PlatformAuthData.url = _loc2_.url.replace("&debug=true","");
            }
         }
         ServerList.setServerXml(m_xmlList[m_tabBar.selectIndex - 1]);
         this.dispatchEvent(new Event("select"));
         CacheData.getInstance().lastDebugServer = m_tabBar.selectIndex;
      }
      
      private function onAllCompleted() : void
      {
         openPanel();
         if(autoSelect)
         {
            m_tabBar.selectIndex = CacheData.getInstance().lastDebugServer;
         }
      }
      
      override public function openPanel() : void
      {
         super.openPanel();
         if(!m_panel)
         {
            return;
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
            m_panel.move(20,150);
         }
      }
      
      override public function closePanel() : void
      {
         super.closePanel();
         if(!m_panel)
         {
            return;
         }
         if(m_panel.isPopUp)
         {
            m_panel.hide();
         }
      }
   }
}

