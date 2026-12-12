package newFunc.musicSetting
{
   import Loading.LoadingConf;
   import com.adobe.serialization.json.JSON;
   import com.adobe.serialization.json.JSONParseError;
   import data.GameData;
   import flash.events.Event;
   import flash.events.SecurityErrorEvent;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   import ui.newGuide.NewGuideControl;
   import ui.prompt.PromptControl;
   import utils.DateManage;
   import utils.HashMap;
   
   public class MusicSettingControl
   {
      
      private static var m_instance:MusicSettingControl;
      
      public var taoYuanMode:int = 0;
      
      public var currentMode:int = 100;
      
      public var upWindowMode:int = 0;
      
      public var currentBgmIndex:int = 0;
      
      public var currentPhone:String;
      
      public var m_panel:MusicSettingPanel;
      
      public var m_phonePanel:MusicSettingPhonePanel;
      
      public function MusicSettingControl()
      {
         super();
         if(m_instance)
         {
            throw "单例";
         }
      }
      
      public static function getInstance() : MusicSettingControl
      {
         if(!m_instance)
         {
            m_instance = new MusicSettingControl();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new MusicSettingPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
      }
      
      public function updatePanel() : void
      {
         if(m_panel)
         {
            m_panel.update();
         }
      }
      
      public function closePanel() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.hide();
         }
      }
      
      public function openPhonePanel() : void
      {
         if(!m_phonePanel)
         {
            m_phonePanel = new MusicSettingPhonePanel();
         }
         if(!m_phonePanel.isPopUp)
         {
            m_phonePanel.show();
         }
      }
      
      public function updatePhonePanel() : void
      {
         if(m_phonePanel)
         {
            m_phonePanel.update();
         }
      }
      
      public function requestWindow(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9143);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public function requestPhoneNumber(param1:String) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(30914);
         _loc2_.writeUTF(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public function requestBind() : void
      {
         var request:URLRequest;
         var map:HashMap;
         var now:Date;
         var timestamp:Number;
         var name:String;
         var url:String;
         var fnComplete:Function;
         var fnError1:Function;
         var fnError2:Function;
         var fnError3:Function;
         var fnError4:Function;
         var fnError5:Function;
         var loader:URLLoader;
         if(LoadingConf.g_insideVer || !LoadingConf.g_releaseVer)
         {
            return;
         }
         request = new URLRequest();
         map = new HashMap();
         now = DateManage.getInstance().getTime();
         timestamp = now.time / 1000;
         name = GameData.me.account;
         url = "http://sjsj-client.wanwan4399.com/php_pro/proxy.php?username=" + name;
         request.url = url;
         request.method = "GET";
         fnComplete = function(param1:Event):void
         {
            var _loc2_:Object = null;
            var _loc4_:Number = NaN;
            var _loc3_:String = null;
            var _loc5_:Boolean = false;
            var _loc6_:Array = null;
            var _loc8_:String = null;
            var _loc9_:ByteArray = null;
            var _loc7_:String = URLLoader(param1.target).data;
            try
            {
               _loc2_ = com.adobe.serialization.json.JSON.decode(_loc7_);
               _loc4_ = Number(_loc2_["code"]);
               _loc3_ = _loc2_["msg"];
               _loc5_ = Boolean(_loc2_["isBinded"]);
               _loc6_ = _loc2_["bindedUser"];
               _loc8_ = _loc2_["sign"];
               if(_loc5_)
               {
                  GameData.me.isBind = 1;
                  _loc9_ = BufferFactory.createBufferEx(9022);
                  _loc9_.writeBoolean(_loc5_);
                  _loc9_.writeUTF(_loc8_);
                  SendData.sendGameData(_loc9_);
                  GameData.me.isBind = 1;
                  if(!NewGuideControl.getInstance().isInGuide())
                  {
                     openPanel();
                  }
               }
            }
            catch(err:JSONParseError)
            {
               PromptControl.getInstance().autoDestroyText("失败1");
            }
         };
         fnError1 = function(param1:*):void
         {
            var _loc2_:String = "";
            if(param1 is SecurityErrorEvent)
            {
               _loc2_ += "SecurityError1 " + SecurityErrorEvent(param1).text;
               PromptControl.getInstance().autoDestroyText(_loc2_);
            }
         };
         fnError2 = function(param1:*):void
         {
            var _loc2_:String = "";
            if(param1 is SecurityErrorEvent)
            {
               _loc2_ += "SecurityError2 " + SecurityErrorEvent(param1).text;
               PromptControl.getInstance().autoDestroyText(_loc2_);
            }
         };
         fnError3 = function(param1:*):void
         {
            var _loc2_:String = "";
            if(param1 is SecurityErrorEvent)
            {
               _loc2_ += "SecurityError3 " + SecurityErrorEvent(param1).text;
               PromptControl.getInstance().autoDestroyText(_loc2_);
            }
         };
         fnError4 = function(param1:*):void
         {
            var _loc2_:String = "";
            if(param1 is SecurityErrorEvent)
            {
               _loc2_ += "SecurityError4 " + SecurityErrorEvent(param1).text;
               PromptControl.getInstance().autoDestroyText(_loc2_);
            }
         };
         fnError5 = function(param1:*):void
         {
            var _loc2_:String = "";
            if(param1 is SecurityErrorEvent)
            {
               _loc2_ += "SecurityError5 " + SecurityErrorEvent(param1).text;
               PromptControl.getInstance().autoDestroyText(_loc2_);
            }
         };
         loader = new URLLoader();
         loader.addEventListener("complete",fnComplete);
         loader.addEventListener("ioError",fnError1);
         loader.addEventListener("diskError",fnError2);
         loader.addEventListener("networkError",fnError3);
         loader.addEventListener("verifyError",fnError4);
         loader.addEventListener("securityError",fnError5);
         loader.load(request);
      }
   }
}

