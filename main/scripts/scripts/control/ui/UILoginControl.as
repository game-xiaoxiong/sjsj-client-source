package control.ui
{
   import Loading.AdvertiseControl;
   import Loading.LoadingConf;
   import cfg.Global;
   import control.HintTextControl;
   import control.RegistControl;
   import control.TimeManage;
   import control.net.NetGameControl;
   import control.prompt.PromptWindowControl;
   import data.IroleData;
   import data.PlayerData;
   import data.ServerList;
   import debuge.DebugLoginSelect;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import net.protocol.logon.Send;
   import ui.login.HintLoginConnect;
   import ui.login.SelectServerView;
   import ui.login.ServerFullView;
   import ui.login.ViewLoginInput;
   import ui.login.WindowCreateRole;
   import ui.login.WindowDeleteRole;
   import ui.login.base.PromptMsgLoginClose;
   import ui.login.base.PromptMsgLoginIOErr;
   import ui.skin.CloseButtonSkin2;
   import utils.DisplayTool;
   import wx.component.GraphicButton;
   
   public final class UILoginControl extends EventDispatcher
   {
      
      private static var g_instance:UILoginControl;
      
      public var m_formLoginInput:ViewLoginInput;
      
      public var m_hintLoginConnect:HintLoginConnect;
      
      private var m_windowCreate:WindowCreateRole;
      
      public var m_windowDel:WindowDeleteRole;
      
      public var m_roleListData:Array;
      
      public var m_currentSelectRoleData:PlayerData;
      
      public var m_currentCreateRoleClassId:int = 1;
      
      private var m_serverFullView:ServerFullView;
      
      private var m_loginsvrCloseView:PromptMsgLoginClose;
      
      private var m_loginsvrIOErrView:PromptMsgLoginIOErr;
      
      private var m_selectServer:SelectServerView = null;
      
      public var changeLineInGame:Boolean = false;
      
      private var closeBtn:GraphicButton = new GraphicButton();
      
      private var m_stepText:TextField;
      
      public function UILoginControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单列");
         }
         init();
      }
      
      public static function getInstance() : UILoginControl
      {
         if(g_instance == null)
         {
            g_instance = new UILoginControl();
         }
         return g_instance;
      }
      
      private function init() : void
      {
         m_formLoginInput = new ViewLoginInput();
         m_roleListData = [];
         m_hintLoginConnect = new HintLoginConnect();
         m_formLoginInput.addEventListener("connect",onAccountComplete);
         if(!(LoadingConf.g_releaseVer && !LoadingConf.g_insideVer))
         {
            DebugLoginSelect.getInstance().init();
         }
      }
      
      public function getDataByPlayerName(param1:String) : PlayerData
      {
         var _loc2_:PlayerData = null;
         for each(_loc2_ in this.m_roleListData)
         {
            if(_loc2_.name == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function hideStepText() : void
      {
         if(m_stepText)
         {
            m_stepText.visible = false;
            DisplayTool.removeFromStage(m_serverFullView);
         }
      }
      
      public function setStepText(param1:String) : void
      {
         var _loc2_:TextFormat = null;
         if(m_stepText == null)
         {
            _loc2_ = new TextFormat("宋体",20,16777215,true);
            _loc2_.align = "center";
            m_stepText = new TextField();
            m_stepText.width = 400;
            m_stepText.defaultTextFormat = _loc2_;
            Global.g_Stage.addChild(m_stepText);
            DisplayTool.centerStageObject(m_stepText,Global.g_Stage);
         }
         m_stepText.htmlText = "<a href=\'event:register\'>" + param1 + "</a>";
      }
      
      public function returnLogin() : void
      {
         if(LoadingConf.g_isMobile)
         {
            NetGameControl.getInstance().forceClose();
         }
         else
         {
            AdvertiseControl.returnLogin();
         }
      }
      
      public function lockCreateRole(param1:Boolean) : void
      {
         if(m_selectServer)
         {
            m_selectServer.destroy();
         }
         m_hintLoginConnect.visible = true;
      }
      
      public function showServerFullView() : void
      {
         if(!m_serverFullView)
         {
            m_serverFullView = new ServerFullView();
         }
         Global.g_Stage.addChild(m_serverFullView);
      }
      
      public function showLoginSvrCloseView() : void
      {
         hideStepText();
         if(!m_loginsvrCloseView)
         {
            m_loginsvrCloseView = new PromptMsgLoginClose();
         }
         PromptWindowControl.getInstance().prompt(m_loginsvrCloseView);
      }
      
      public function showLoginSvrIOErrView() : void
      {
         hideStepText();
         if(!m_loginsvrIOErrView)
         {
            m_loginsvrIOErrView = new PromptMsgLoginIOErr();
         }
         PromptWindowControl.getInstance().prompt(m_loginsvrIOErrView);
      }
      
      private function onAccountComplete(param1:Event) : void
      {
         dispatchEvent(new Event("GAME_START_CONNECT"));
      }
      
      public function autoSelecteServer(param1:Array) : Boolean
      {
         var _loc3_:Object = null;
         if(!param1 || param1.length == 0)
         {
            return false;
         }
         var _loc2_:int = getAServerIndex(param1);
         _loc3_ = ServerList.getServerInfo(param1[_loc2_].id);
         if(_loc3_ != null)
         {
            ServerList.gameIp = _loc3_.gameIp;
            ServerList.gamePort = _loc3_.gamePort;
            ServerList.chatIp = _loc3_.chatIp;
            ServerList.chatPort = _loc3_.chatPort;
            ServerList.serverName = _loc3_.name;
            ServerList.lineId = _loc3_.byid;
            UILoginControl.getInstance().m_hintLoginConnect.visible = false;
            DisplayTool.removeFromStage(UILoginControl.getInstance().m_formLoginInput);
            if(!(LoadingConf.g_releaseVer && !LoadingConf.g_insideVer))
            {
               DebugLoginSelect.getInstance().closePanel();
            }
            UILoginControl.getInstance().m_hintLoginConnect.visible = true;
            UILoginControl.getInstance().lockSelectServer(true);
            Send.sendSelectSvr(ServerList.gameIp,ServerList.gamePort,ServerList.lineId);
            return true;
         }
         return false;
      }
      
      private function getAServerIndex(param1:Array) : int
      {
         var _loc5_:int = 0;
         var _loc2_:Array = [];
         var _loc4_:Array = [];
         var _loc3_:Array = [];
         var _loc6_:Array = [];
         _loc5_ = 0;
         while(_loc5_ < param1.length)
         {
            switch(param1[_loc5_].popularity)
            {
               case 5:
                  _loc6_.push(_loc5_);
                  break;
               case 4:
                  _loc2_.push(_loc5_);
                  break;
               case 3:
                  _loc2_.push(_loc5_);
                  break;
               case 2:
                  _loc4_.push(_loc5_);
                  break;
               case 1:
                  _loc3_.push(_loc5_);
            }
            _loc5_++;
         }
         if(_loc2_.length != 0)
         {
            return getRandInArr(_loc2_);
         }
         if(_loc4_.length != 0)
         {
            return getRandInArr(_loc4_);
         }
         if(_loc3_.length != 0)
         {
            return getRandInArr(_loc3_);
         }
         if(_loc6_.length != 0)
         {
            return getRandInArr(_loc6_);
         }
         showServerFullView();
         return 0;
      }
      
      private function getRandInArr(param1:Array) : int
      {
         if(param1.length == 0)
         {
            return 0;
         }
         var _loc2_:int = Math.floor(param1.length * Math.random());
         return param1[_loc2_];
      }
      
      public function showSelectServerView() : void
      {
         hideStepText();
         if(!m_selectServer)
         {
            m_selectServer = new SelectServerView();
         }
         Global.g_SceneManager.addChildToScene(m_selectServer,8);
         m_selectServer.addEventListener("GAME_SELECT_SERVER",onSelectServer);
         m_selectServer.showServerListView();
         m_hintLoginConnect.visible = false;
         DisplayTool.removeFromStage(m_formLoginInput);
         if(!(LoadingConf.g_releaseVer && !LoadingConf.g_insideVer))
         {
            DebugLoginSelect.getInstance().closePanel();
         }
      }
      
      public function showServerListView() : void
      {
         if(!m_selectServer)
         {
            return;
         }
         m_selectServer.showServerListView();
      }
      
      public function removeSelectServerView() : void
      {
         if(!m_selectServer)
         {
            return;
         }
         DisplayTool.removeFromStage(m_selectServer);
      }
      
      public function lockSelectServer(param1:Boolean) : void
      {
         if(!m_selectServer)
         {
            return;
         }
         m_selectServer.mouseChildren = !param1;
         m_selectServer.mouseEnabled = !param1;
      }
      
      public function showSelectServerViewInGame() : void
      {
         if(!m_selectServer)
         {
            m_selectServer = new SelectServerView();
         }
         changeLineInGame = true;
         showSelectServerView();
         closeBtn.skin = CloseButtonSkin2;
         closeBtn.buttonMode = true;
         closeBtn.addEventListener("click",this.closeBtn_clickHandler);
         Global.g_Stage.addChild(closeBtn);
         closeBtn.x = m_selectServer.x + m_selectServer.width - 140;
         closeBtn.y = m_selectServer.y + 138;
      }
      
      public function closeBtn_clickHandler(param1:MouseEvent) : void
      {
         if(!m_selectServer)
         {
            return;
         }
         removeSelectServerView();
         if(closeBtn.parent)
         {
            Global.g_Stage.removeChild(closeBtn);
         }
         m_selectServer.mouseEnabled = true;
         m_selectServer.mouseChildren = true;
         m_selectServer.selectType = 1;
      }
      
      public function destroy() : void
      {
         if(this.m_formLoginInput)
         {
            this.m_formLoginInput.destroy();
            this.m_formLoginInput = null;
         }
         g_instance = null;
         if(m_selectServer)
         {
            this.m_selectServer.destroy();
            this.m_selectServer = null;
         }
      }
      
      private function onSelectServer(param1:Event) : void
      {
         var delayLogin:Function;
         var delayTime:int;
         var e:Event = param1;
         m_hintLoginConnect.hint("");
         Global.g_Stage.addChild(m_hintLoginConnect);
         DisplayTool.centerStageObject(m_hintLoginConnect,Global.g_Stage);
         DisplayTool.removeFromStage(m_serverFullView);
         m_hintLoginConnect.visible = true;
         if(m_selectServer)
         {
            m_selectServer.mouseEnabled = false;
            m_selectServer.mouseChildren = false;
         }
         delayLogin = function():void
         {
            Send.sendSelectSvr(ServerList.gameIp,ServerList.gamePort,ServerList.lineId);
            TimeManage.getInstance().remove(delayLogin);
         };
         delayTime = Math.random() * 1000 + 500;
         trace("延迟登录2：" + delayTime);
         TimeManage.getInstance().add(delayTime,delayLogin);
      }
      
      public function onServerFull() : void
      {
         m_hintLoginConnect.visible = false;
         if(m_selectServer)
         {
            m_selectServer.mouseEnabled = true;
            m_selectServer.mouseChildren = true;
         }
         else
         {
            showSelectServerView();
         }
         HintTextControl.getInstance().showMsgById(1302);
      }
      
      public function showLoginCreateRole() : void
      {
         if(!m_windowCreate)
         {
            m_windowCreate = new WindowCreateRole();
         }
         Global.g_SceneManager.addChildToScene(m_windowCreate,8);
      }
      
      public function hideLoginCreateRole() : void
      {
         RegistControl.getInstance().closeRegistPanel();
         if(!m_windowCreate)
         {
            return;
         }
         m_windowCreate.lock(false);
         DisplayTool.removeFromStage(m_windowCreate);
      }
      
      public function lockWindowCreate(param1:Boolean) : void
      {
         if(!m_windowCreate)
         {
            return;
         }
         m_windowCreate.lock(param1);
      }
      
      public function getSex() : int
      {
         if(!m_windowCreate)
         {
            return 0;
         }
         return m_windowCreate.getSex();
      }
      
      public function getCreateName() : String
      {
         if(!m_windowCreate)
         {
            return "";
         }
         return m_windowCreate.getCreateName();
      }
      
      private function onCreateRoleSelect(param1:Event) : void
      {
         m_currentCreateRoleClassId = int(param1.type.replace("loginCreateRoleSelect",""));
         onReadyToGetBarData(null);
      }
      
      private function onReadyToGetBarData(param1:Event) : void
      {
      }
      
      public function lockSelectRole(param1:Boolean) : void
      {
      }
      
      public function deleteRoleFromServer(param1:String) : void
      {
         var _loc2_:IroleData = null;
         var _loc3_:int = 0;
         while(_loc3_ < m_roleListData.length)
         {
            _loc2_ = m_roleListData[_loc3_];
            if(_loc2_.name == param1)
            {
               m_roleListData.splice(_loc3_,1);
               break;
            }
            _loc3_++;
         }
         onReadyToGetRoleList(null);
         UILoginControl.getInstance().lockSelectRole(false);
      }
      
      public function showLoginSelectRole() : void
      {
      }
      
      public function hideLoginSelectRole() : void
      {
      }
      
      private function onRoleSelected(param1:Event) : void
      {
         var _loc2_:int = int(param1.type.replace("RoleSelected","")) - 1;
         var _loc3_:PlayerData = this.m_roleListData[_loc2_];
         this.m_currentSelectRoleData = _loc3_;
      }
      
      private function onReadyToGetRoleList(param1:Event) : void
      {
      }
   }
}

