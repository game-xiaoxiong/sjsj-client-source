package control
{
   import cfg.Global;
   import common.php_interface.PayJs;
   import control.gp.GPControl;
   import control.prompt.PromptWindowControl;
   import control.ui.ChatControl;
   import data.DataChatMsg;
   import data.HintTextData;
   import data.propData.PropBaseData;
   import event.LocalEvent;
   import flash.utils.Dictionary;
   import func.Poster.FirstRechargeControl;
   import ui.backpack.BackpackControl;
   import ui.log.LogManager;
   import ui.prompt.IHintTextControl;
   import ui.prompt.PromptControl;
   import ui.prompt.PromptHintText;
   import ui.sysRight.SysRightControl;
   import utils.StringUtil;
   
   public class HintTextControl implements IHintTextControl
   {
      
      private static var m_instance:HintTextControl;
      
      public static var PACKAGE_STR:String = "control.HintTextControl";
      
      private var m_dictData:Dictionary;
      
      public function HintTextControl()
      {
         super();
         init();
      }
      
      public static function getInstance() : HintTextControl
      {
         if(!m_instance)
         {
            m_instance = new HintTextControl();
         }
         return m_instance;
      }
      
      public function init() : void
      {
         m_dictData = new Dictionary(true);
      }
      
      public function getCallBackByName(param1:String) : Function
      {
         switch(param1)
         {
            case "我要充值":
               return PayJs.ShowPayView;
            case "马上清理":
               return BackpackControl.getInstance().openPanelBackpack;
            case "快速开通GP":
               return GPControl.getInstance().openQuickPayPanel;
            default:
               return null;
         }
      }
      
      private function showAutoDesctroyText(param1:String, param2:int) : void
      {
         PromptControl.getInstance().autoDestroyText(param1);
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("GAMETEXT_EVENT",param2));
      }
      
      private function showSysRightInfo(param1:String, param2:int) : void
      {
         SysRightControl.getInstance().addSysPrompt(param1);
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("GAMETEXT_EVENT",param2));
      }
      
      private function showSysChatText(param1:String, param2:int) : void
      {
         var _loc3_:DataChatMsg = null;
         _loc3_ = new DataChatMsg();
         _loc3_.channelId = 5;
         _loc3_.msgStr = param1;
         ChatControl.getInstance().addChatMsg(_loc3_);
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("GAMETEXT_EVENT",param2));
      }
      
      private function senChatLegend(param1:int, param2:Array, param3:PropBaseData = null) : void
      {
         var _loc4_:String = ChatControl.getInstance().makeUserDefinedMsg(param1,param2);
         ChatControl.getInstance().sendUserDefinedChannelMsg(11,_loc4_,param3);
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("GAMETEXT_EVENT",param1));
      }
      
      private function showSysMsgDlg(param1:HintTextData) : void
      {
         var _loc2_:PromptHintText = new PromptHintText(param1);
         _loc2_.isModal = true;
         PromptWindowControl.getInstance().prompt(_loc2_);
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("GAMETEXT_EVENT",param1.id));
      }
      
      public function getHintTextMsg(param1:int, param2:Array = null) : PromptHintText
      {
         var _loc3_:String = null;
         var _loc4_:HintTextData = this.getHintTextById(param1);
         var _loc5_:HintTextData = _loc4_.clone();
         if(param2)
         {
            _loc3_ = converMsgByArr(_loc5_.text,param2);
            _loc5_.text = _loc3_;
         }
         var _loc6_:PromptHintText = new PromptHintText(_loc5_);
         _loc6_.isModal = true;
         return _loc6_;
      }
      
      public function showBagFullMsg() : void
      {
         if(GPControl.getInstance().myGPData.vipLevel >= 5)
         {
            this.showMsgById(2506);
         }
         else
         {
            this.showMsgById(2504,GPControl.getInstance().openQuickPayPanel);
         }
      }
      
      public function showMsgById(param1:int, param2:Function = null) : void
      {
         if(param1 == 903 && FirstRechargeControl.getInstance().status != 3)
         {
            if(FirstRechargeControl.getInstance().openPanel(2))
            {
               return;
            }
         }
         var _loc3_:HintTextData = this.getHintTextById(param1);
         if(_loc3_ == null)
         {
            Global.g_LocalEvents.dispatchEvent(new LocalEvent("GAMETEXT_EVENT",param1));
            LogManager.logTrace(PACKAGE_STR,"showMsgById 未能找到匹配的text: " + param1.toString());
            return;
         }
         _loc3_.callBack = param2;
         showMsg(param1,_loc3_);
      }
      
      public function showMsgByIdArg(param1:int, param2:Array, param3:Function = null) : void
      {
         showMsgByIdArgWithProp(param1,param2,null,param3);
      }
      
      public function showMsgByIdArgWithProp(param1:int, param2:Array, param3:PropBaseData = null, param4:Function = null) : void
      {
         var _loc6_:HintTextData = this.getHintTextById(param1);
         if(_loc6_.type == "TK_LEGEND")
         {
            senChatLegend(param1,param2,param3);
            return;
         }
         if(_loc6_ == null)
         {
            Global.g_LocalEvents.dispatchEvent(new LocalEvent("GAMETEXT_EVENT",param1));
            LogManager.logTrace(PACKAGE_STR,"showMsgById 未能找到匹配的text: " + param1.toString());
            return;
         }
         var _loc7_:HintTextData = _loc6_.clone();
         _loc7_.callBack = param4;
         var _loc5_:String = converMsgByArr(_loc7_.text,param2);
         _loc7_.text = _loc5_;
         showMsg(param1,_loc7_);
      }
      
      public function converMsgByArr(param1:String, param2:Array) : String
      {
         var _loc3_:int = 0;
         var _loc4_:String = null;
         _loc3_ = 0;
         while(_loc3_ < param2.length)
         {
            _loc4_ = "$" + (_loc3_ + 1).toString();
            param1 = param1.replace(_loc4_,param2[_loc3_]);
            _loc3_++;
         }
         return param1;
      }
      
      private function showMsg(param1:int, param2:HintTextData) : Boolean
      {
         switch(param2.type)
         {
            case "TK_SYS_UP":
               showAutoDesctroyText(param2.text,param2.id);
               break;
            case "TK_SYS_LEFT":
               showSysChatText(param2.text,param2.id);
               break;
            case "TK_SYS_RIGHT":
               showSysRightInfo(param2.text,param2.id);
               break;
            case "TK_DIAG":
               showSysMsgDlg(param2);
               break;
            default:
               LogManager.logTrace(PACKAGE_STR,"不支持的类型。");
               return false;
         }
         return true;
      }
      
      public function getHintTextById(param1:int) : HintTextData
      {
         var _loc4_:XML = null;
         var _loc5_:* = null;
         var _loc3_:* = null;
         if(m_dictData[param1])
         {
            return m_dictData[param1] as HintTextData;
         }
         _loc4_ = Global.g_ResourcesManager.getResXML("GameText");
         if(_loc4_ == null)
         {
            return null;
         }
         _loc5_ = _loc4_.item.(@ID == param1);
         if(_loc5_ == null)
         {
            return null;
         }
         var _loc2_:HintTextData = new HintTextData();
         _loc2_.type = String(_loc5_.@Type);
         _loc2_.text = String(_loc5_.@Text);
         _loc2_.id = int(_loc5_.@ID);
         _loc2_.title = String(_loc5_.@Title);
         _loc2_.tips = String(_loc5_.@Tips);
         _loc2_.btnLab = StringUtil.extractStringToArray(String(_loc5_.@BtnLab));
         m_dictData[_loc2_.id] = _loc2_;
         return _loc2_;
      }
   }
}

