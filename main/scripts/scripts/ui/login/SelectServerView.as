package ui.login
{
   import cfg.Global;
   import cfg.staticCFG;
   import com.utils.RandUtil;
   import control.HintTextControl;
   import control.load.ResetBitmap;
   import control.prompt.PromptWindowControl;
   import control.ui.UILoginControl;
   import data.ServerList;
   import event.ParameterEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.utils.Dictionary;
   import flash.utils.getTimer;
   import module.ModuleWithProgressBar;
   import ui.activity.PromptMsgCanCallBack;
   import ui.base.SjCustomPage;
   import ui.login.base.SelectServerBtn;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import uiComponent.text.F_limitNumberInput;
   
   public class SelectServerView extends ModuleWithProgressBar
   {
      
      public static const ALL_SERVER:int = 1;
      
      private static const RECOMMEND_SERVER:int = 2;
      
      private var m_mainView:MovieClip;
      
      private var m_backGround:ResetBitmap;
      
      private var m_titleImg:MovieClip;
      
      private var m_btnArr:Vector.<SelectServerBtn>;
      
      private var m_showAllServerBtn:F_button;
      
      private var m_showRecommandServerBtn:F_button;
      
      private var m_page:SjCustomPage;
      
      private var m_inputLab:F_limitNumberInput;
      
      private var m_inputIndex:int;
      
      private var m_errrorTip:F_label;
      
      private var m_enterBtn:F_button;
      
      private var m_favoritesBtn:SimpleButton;
      
      private var m_curPage:int;
      
      private var m_totalPage:int;
      
      public var m_selectType:int;
      
      private var m_recommandServerList:Array;
      
      private var m_allServerList:Array;
      
      private var m_aliveServerList:Array;
      
      private var m_rand2DList:Array = new Array(6);
      
      private var m_hasChangeText:Boolean = false;
      
      private var hidenServerList:Boolean;
      
      private var reqStatus:Boolean = true;
      
      public function SelectServerView()
      {
         super();
         m_recommandServerList = [];
         loadSwf("SelectServer_Res");
      }
      
      public function set selectType(param1:int) : void
      {
         m_selectType = param1;
      }
      
      override public function onloadingCompleted() : void
      {
         super.onloadingCompleted();
         init();
         pushAllMovingObjects();
      }
      
      override protected function pushAllMovingObjects() : void
      {
         super.pushAllMovingObjects();
         pushMovingObject(m_favoritesBtn);
      }
      
      override public function init() : void
      {
         var _loc3_:SelectServerBtn = null;
         var _loc1_:String = null;
         var _loc2_:int = 0;
         m_backGround = new ResetBitmap();
         addChild(m_backGround);
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_SelectServer_MainView") as MovieClip;
         addChild(m_mainView);
         m_titleImg = m_mainView["fla_mcTitle"];
         m_titleImg.gotoAndStop(2);
         m_btnArr = new Vector.<SelectServerBtn>();
         _loc2_ = 1;
         while(_loc2_ <= 10)
         {
            _loc1_ = "fla_mcServerBtn" + _loc2_.toString();
            _loc3_ = new SelectServerBtn(m_mainView[_loc1_]);
            _loc3_.visible = false;
            _loc3_.addEventListener("click",onBtnClick);
            m_btnArr.push(_loc3_);
            _loc2_++;
         }
         m_inputLab = new F_limitNumberInput(m_mainView["fla_textSelectedServer"]);
         m_inputLab.limitMaxNum = 1000;
         m_inputLab.text = "1";
         m_inputLab.addEventListener("change",onTextInput);
         m_enterBtn = new F_button(m_mainView["fla_btnEnter"]);
         m_errrorTip = new F_label(m_mainView["fla_texEnterError"]);
         m_enterBtn.addEventListener("click",onEnterbtnClick);
         m_errrorTip.visible = false;
         m_page = new SjCustomPage(3);
         m_page.preBtn = m_mainView["fla_btnPrePage"];
         m_page.nextBtn = m_mainView["fla_btnNextPage"];
         m_page.pageLab = m_mainView["fla_textPageNum"];
         m_page.addEventListener("PAGE_CHANGE",onPageChange);
         m_favoritesBtn = m_mainView["fla_btnFavorites"] as SimpleButton;
         m_favoritesBtn.addEventListener("click",ViewLoginInput.onFavoritesSite);
         m_showRecommandServerBtn = new F_button(m_mainView["fla_btnRecommandServer"]);
         m_showRecommandServerBtn.addEventListener("click",onBtnRecommandServerClick);
         m_showAllServerBtn = new F_button(m_mainView["fla_btnAllServer"]);
         m_showAllServerBtn.addEventListener("click",onBtnAllServerClick);
         m_backGround.getBitmapDataByStr("SJ_LoginView_BackGround");
         m_enterBtn.enabled = false;
         getTimeFromServer();
         showServerListView();
      }
      
      private function onTextInput(param1:Event) : void
      {
         m_inputLab.removeEventListener("change",onTextInput);
         this.m_hasChangeText = true;
      }
      
      private function onPageChange(param1:ParameterEvent) : void
      {
         showList(m_selectType,true);
      }
      
      public function clearList() : void
      {
         for each(var _loc1_:SelectServerBtn in m_btnArr)
         {
            _loc1_.visible = false;
         }
      }
      
      private function onTimeIOError(param1:Event) : void
      {
      }
      
      protected function onTimeFinish(param1:Event) : void
      {
         reqStatus = false;
         var _loc2_:URLLoader = param1.target as URLLoader;
         var _loc4_:String = _loc2_.data as String;
         var _loc3_:Array = _loc4_.split(",");
         if(_loc3_[1] == "1")
         {
            hidenServerList = true;
            m_enterBtn.enabled = false;
            this.clearList();
         }
         else
         {
            hidenServerList = false;
            m_enterBtn.enabled = true;
            showList(2);
         }
      }
      
      private function getTimeFromServer() : void
      {
         var _loc1_:URLLoader = new URLLoader();
         var _loc3_:int = getTimer();
         var _loc2_:URLRequest = new URLRequest("http://sjsj-client.wanwan4399.com/www_sjsj/time3.php?" + _loc3_.toString());
         _loc2_.method = "POST";
         _loc1_.dataFormat = "text";
         _loc1_.addEventListener("complete",onTimeFinish,false,0,true);
         _loc1_.addEventListener("ioError",onTimeIOError,false,0,true);
         _loc1_.addEventListener("diskError",onTimeIOError,false,0,true);
         _loc1_.addEventListener("networkError",onTimeIOError,false,0,true);
         _loc1_.addEventListener("verifyError",onTimeIOError,false,0,true);
         _loc1_.addEventListener("securityError",onTimeIOError,false,0,true);
         _loc1_.load(_loc2_);
      }
      
      public function showList(param1:int, param2:Boolean = false) : void
      {
         var _loc3_:String = null;
         if(reqStatus || this.hidenServerList)
         {
            return;
         }
         if(!param2)
         {
            m_selectType = param1;
         }
         clearList();
         var _loc4_:Array = null;
         if(m_selectType == 1)
         {
            _loc4_ = ServerList.serverList;
         }
         else if(m_selectType == 2)
         {
            _loc4_ = m_recommandServerList;
         }
         var _loc6_:Array = [];
         var _loc7_:int = 0;
         _loc7_ = 0;
         while(_loc7_ < _loc4_.length)
         {
            if(_loc4_[_loc7_].show == 1)
            {
               _loc6_.push(_loc4_[_loc7_]);
            }
            _loc7_++;
         }
         if(_loc6_ == null)
         {
            m_page.maxPage = 0;
            m_page.reset();
            return;
         }
         m_page.maxPage = Math.ceil(_loc6_.length / 10);
         var _loc5_:uint = (m_page.curPage - 1) * 10;
         _loc7_ = 0;
         while(_loc5_ < m_page.curPage * 10 && _loc5_ < _loc6_.length)
         {
            if(_loc6_[_loc5_].show == 0)
            {
               _loc5_++;
            }
            else
            {
               m_btnArr[_loc7_].name = String(_loc5_);
               _loc3_ = "";
               m_btnArr[_loc7_].index = _loc6_[_loc5_].byid;
               m_btnArr[_loc7_].labelText = _loc6_[_loc5_].name;
               if(_loc6_[_loc5_].byid == ServerList.lastLoginSvr)
               {
                  m_btnArr[_loc7_].frameType = 2;
               }
               else
               {
                  m_btnArr[_loc7_].frameType = 1;
               }
               m_btnArr[_loc7_].popularity = _loc6_[_loc5_].popularity;
               m_btnArr[_loc7_].visible = true;
               _loc7_++;
               _loc5_++;
            }
         }
      }
      
      private function computeRecommandServerList() : void
      {
         var _loc20_:int = 0;
         var _loc17_:int = 0;
         var _loc3_:int = 0;
         var _loc10_:Array = null;
         var _loc23_:Object = null;
         var _loc6_:int = 0;
         var _loc21_:int = 0;
         var _loc18_:int = 0;
         var _loc22_:int = 0;
         var _loc19_:int = 0;
         var _loc7_:int = 0;
         var _loc11_:int = 0;
         var _loc13_:int = 0;
         m_aliveServerList = [];
         _loc17_ = 0;
         while(_loc17_ < ServerList.serverList.length)
         {
            if(ServerList.serverList[_loc17_].show == 1)
            {
               ServerList.serverList[_loc17_].count = ServerList.serverList[_loc17_].popularity;
               ServerList.serverList[_loc17_].used = false;
               if(ServerList.serverList[_loc17_].count == -1)
               {
                  ServerList.serverList[_loc17_].count = 6;
               }
               if(_loc13_ < ServerList.serverList[_loc17_].byid)
               {
                  _loc13_ = int(ServerList.serverList[_loc17_].byid);
               }
               m_aliveServerList.push(ServerList.serverList[_loc17_]);
            }
            _loc17_++;
         }
         m_recommandServerList = [];
         m_aliveServerList.sortOn(["count","byid"],[2 | 0x10,16]);
         _loc17_ = 0;
         while(_loc17_ < 6)
         {
            m_rand2DList[_loc17_] = [];
            _loc17_++;
         }
         _loc17_ = 0;
         while(_loc17_ < m_aliveServerList.length)
         {
            m_rand2DList[m_aliveServerList[_loc17_]["count"] - 1].push(m_aliveServerList[_loc17_]);
            _loc17_++;
         }
         var _loc26_:Array = [1,2,4,1,1,1];
         _loc17_ = 0;
         while(_loc17_ <= 5)
         {
            if(_loc26_[_loc17_] > m_rand2DList[_loc17_].length)
            {
               _loc26_[_loc17_] = m_rand2DList[_loc17_].length;
            }
            _loc17_++;
         }
         var _loc27_:int = 0;
         var _loc4_:int = 0;
         var _loc16_:int = 0;
         _loc17_ = 0;
         while(_loc17_ <= 5)
         {
            _loc27_ += _loc26_[_loc17_];
            _loc17_++;
         }
         _loc4_ = 10 - _loc27_;
         var _loc8_:Array = [2,3,1,4,0,5];
         _loc17_ = 0;
         while(_loc4_ > 0)
         {
            _loc3_ = int(_loc8_[_loc17_]);
            if(_loc26_[_loc3_] < m_rand2DList[_loc3_].length)
            {
               _loc16_ = m_rand2DList[_loc3_].length - _loc26_[_loc3_];
               if(_loc16_ > _loc4_)
               {
                  _loc26_[_loc3_] += _loc4_;
                  break;
               }
               _loc26_[_loc3_] += _loc16_;
               _loc4_ -= _loc16_;
            }
            if(_loc17_ == 5)
            {
               break;
            }
            _loc17_++;
         }
         _loc17_ = 5;
         while(_loc17_ >= 0)
         {
            if(_loc17_ == 0)
            {
               _loc10_ = [];
               _loc20_ = 0;
               while(_loc20_ < _loc26_[_loc17_])
               {
                  _loc10_.push(m_rand2DList[_loc17_][_loc20_]);
                  _loc20_++;
               }
            }
            else
            {
               _loc10_ = RandUtil.delRandFromArray(m_rand2DList[_loc17_],_loc26_[_loc17_]);
            }
            if(_loc10_ && _loc10_.length)
            {
               m_recommandServerList = m_recommandServerList.concat(_loc10_);
            }
            _loc17_--;
         }
         var _loc1_:Boolean = false;
         _loc17_ = 0;
         while(_loc17_ < m_aliveServerList.length)
         {
            if(m_aliveServerList[_loc17_].id == ServerList.lastLoginSvr)
            {
               _loc20_ = 0;
               while(_loc20_ < m_recommandServerList.length)
               {
                  if(m_recommandServerList[_loc20_].id == m_aliveServerList[_loc17_].id)
                  {
                     _loc1_ = true;
                     break;
                  }
                  _loc20_++;
               }
               if(_loc1_ == false)
               {
                  _loc20_ = 0;
                  while(_loc20_ < m_recommandServerList.length)
                  {
                     if(m_recommandServerList[_loc20_].count == m_aliveServerList[_loc17_].count)
                     {
                        m_recommandServerList[_loc20_] = m_aliveServerList[_loc17_];
                        _loc1_ = true;
                        break;
                     }
                     _loc20_++;
                  }
                  if(_loc1_ == false)
                  {
                     m_recommandServerList[m_recommandServerList.length - 1] = m_aliveServerList[_loc17_];
                     m_recommandServerList.sortOn(["count"],2);
                  }
               }
               break;
            }
            _loc17_++;
         }
         var _loc2_:Array = [222,22,10,12,14,16];
         var _loc5_:Dictionary = new Dictionary();
         var _loc12_:Boolean = true;
         var _loc14_:Boolean = true;
         var _loc25_:Boolean = true;
         for each(_loc23_ in m_recommandServerList)
         {
            _loc21_ = 0;
            while(_loc21_ < _loc2_.length)
            {
               if(int(_loc23_.id) == _loc2_[_loc21_])
               {
                  _loc5_[_loc2_[_loc21_]] = false;
               }
               _loc21_++;
            }
         }
         _loc18_ = 0;
         while(_loc18_ < _loc2_.length)
         {
            _loc23_ = ServerList.getServerInfo(_loc2_[_loc18_]);
            if(_loc23_)
            {
               if(_loc5_[_loc2_[_loc18_]] != false)
               {
                  if(m_recommandServerList.length < 10)
                  {
                     m_recommandServerList.push(_loc23_);
                  }
                  else
                  {
                     switch(_loc2_[_loc18_])
                     {
                        case 222:
                           _loc22_ = 2;
                           break;
                        case 22:
                           _loc22_ = 3;
                           break;
                        default:
                           _loc22_ = (_loc2_[_loc18_] - 10) / 2 + 4;
                     }
                     m_recommandServerList[_loc22_] = _loc23_;
                  }
               }
            }
            _loc18_++;
         }
         var _loc9_:Array = [];
         var _loc15_:Array = [1,2,3,4,6,7,8,9,10];
         var _loc24_:Array = ["周年1服","周年2服","周年3服","主公快跑1","主公快跑2","主公快跑3","主公快跑4","主公快跑5","主公快跑6"];
         _loc19_ = 0;
         while(_loc19_ < _loc15_.length)
         {
            _loc23_ = ServerList.getServerInfo(_loc15_[_loc19_]);
            if(_loc23_)
            {
               _loc23_.name = _loc24_[_loc19_];
               _loc9_.push(_loc23_);
            }
            _loc19_++;
         }
         _loc7_ = 0;
         while(_loc7_ < m_recommandServerList.length)
         {
            _loc23_ = m_recommandServerList[_loc7_];
            _loc11_ = int(_loc23_.id);
            if(_loc15_.indexOf(_loc11_) < 0)
            {
               _loc9_.push(_loc23_);
            }
            _loc7_++;
         }
         m_recommandServerList = _loc9_;
      }
      
      private function getLineFromStar(param1:int, param2:int) : Array
      {
         var _loc3_:Array = RandUtil.delRandFromArray(m_rand2DList[param1],param2);
         if(_loc3_)
         {
            m_recommandServerList = m_recommandServerList.concat(_loc3_);
            return _loc3_;
         }
         return null;
      }
      
      private function onBtnRecommandServerClick(param1:MouseEvent) : void
      {
         m_showRecommandServerBtn.visible = false;
         m_showAllServerBtn.visible = true;
         m_titleImg.gotoAndStop(2);
         m_page.reset();
         computeRecommandServerList();
         showList(2);
      }
      
      private function autoSelect() : void
      {
         if(!m_aliveServerList)
         {
            computeRecommandServerList();
         }
         UILoginControl.getInstance().autoSelecteServer(m_aliveServerList);
      }
      
      private function onBtnAllServerClick(param1:MouseEvent) : void
      {
         m_showRecommandServerBtn.visible = true;
         m_showAllServerBtn.visible = false;
         m_titleImg.gotoAndStop(1);
         m_page.reset();
         computeRecommandServerList();
         showList(1);
      }
      
      public function showServerListView() : void
      {
         if(!m_isComplete)
         {
            return;
         }
         computeRecommandServerList();
         onBtnRecommandServerClick(null);
      }
      
      override public function destroy() : void
      {
         super.destroy();
         if(this.parent)
         {
            this.parent.removeChild(this);
         }
         while(this.numChildren)
         {
            this.removeChildAt(0);
         }
         for each(var _loc1_:SelectServerBtn in m_btnArr)
         {
            _loc1_.destroy();
         }
         try
         {
            stage.removeEventListener("keyDown",onKeyDown);
         }
         catch(_error:Error)
         {
         }
         m_titleImg = null;
         m_btnArr = null;
         this.visible = false;
      }
      
      private function onKeyDown(param1:KeyboardEvent) : void
      {
         if(param1.keyCode == 13)
         {
            if(!setIpPort(0))
            {
               return;
            }
            stage.focus = null;
            dispatchEvent(new Event("GAME_SELECT_SERVER"));
         }
      }
      
      private function onBtnClick(param1:MouseEvent) : void
      {
         if(!setIpPort(int(param1.target.name)))
         {
            return;
         }
         stage.focus = null;
         dispatchEvent(new Event("GAME_SELECT_SERVER"));
      }
      
      private function onEnterbtnClick(param1:MouseEvent) : void
      {
         var _loc3_:* = null;
         var _loc2_:Object = null;
         var _loc4_:int = 0;
         m_inputIndex = int(m_inputLab.text);
         if(m_inputIndex < 1 || !m_hasChangeText && (!m_aliveServerList[m_inputIndex - 1] || m_aliveServerList[m_inputIndex - 1].popularity == -1 && staticCFG.vipInfo != 6))
         {
            this.autoSelect();
            return;
         }
         var _loc5_:Array = ServerList.serverList;
         _loc4_ = 0;
         while(_loc4_ < m_aliveServerList.length)
         {
            _loc2_ = m_aliveServerList[_loc4_];
            trace(_loc4_,"byid:",_loc2_.byid);
            trace(_loc2_);
            if(_loc2_.byid == m_inputIndex)
            {
               if(setIpPort(m_inputIndex - 1,1))
               {
                  stage.focus = null;
                  dispatchEvent(new Event("GAME_SELECT_SERVER"));
               }
               return;
            }
            _loc4_++;
         }
         m_errrorTip.visible = true;
      }
      
      private function setIpPort(param1:Object, param2:int = 0) : Boolean
      {
         var _loc4_:int = 0;
         var _loc6_:PromptMsgCanCallBack = null;
         var _loc5_:Boolean = true;
         var _loc3_:Array = null;
         if(param2 == 0)
         {
            param2 = m_selectType;
         }
         if(param2 == 1)
         {
            trace("index",param1,"_selectType = ALL_SERVER");
            _loc3_ = ServerList.serverList;
         }
         else if(param2 == 2)
         {
            _loc3_ = m_recommandServerList;
         }
         m_aliveServerList = [];
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            if(_loc3_[_loc4_].show == 1)
            {
               m_aliveServerList.push(_loc3_[_loc4_]);
            }
            _loc4_++;
         }
         _loc4_ = 0;
         while(_loc4_ < m_aliveServerList.length)
         {
            if(m_aliveServerList[_loc4_].popularity != -1)
            {
               _loc5_ = false;
            }
            _loc4_++;
         }
         if(_loc5_ && staticCFG.vipInfo != 6)
         {
            UILoginControl.getInstance().showServerFullView();
            return false;
         }
         if(m_aliveServerList[param1].popularity < 1 || m_aliveServerList[param1].popularity > 5)
         {
            if(m_aliveServerList[param1].popularity != -1 || staticCFG.vipInfo < 6)
            {
               HintTextControl.getInstance().showMsgById(1301);
               return false;
            }
         }
         if(ServerList.isReInGame && ServerList.lineId == m_aliveServerList[param1].byid)
         {
            _loc6_ = new PromptMsgCanCallBack("您已在当前线路","提示",3,null);
            PromptWindowControl.getInstance().prompt(_loc6_);
            UILoginControl.getInstance().closeBtn_clickHandler(null);
            return false;
         }
         ServerList.gameIp = m_aliveServerList[param1].gameIp;
         ServerList.gamePort = m_aliveServerList[param1].gamePort;
         ServerList.chatIp = m_aliveServerList[param1].chatIp;
         ServerList.chatPort = m_aliveServerList[param1].chatPort;
         ServerList.serverName = m_aliveServerList[param1].name;
         ServerList.lineId = m_aliveServerList[param1].byid;
         return true;
      }
   }
}

