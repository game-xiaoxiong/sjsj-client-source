package ui.exChange
{
   import cfg.Global;
   import com.adobe.crypto.MD5;
   import data.LogOnData;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.net.URLRequest;
   import flash.net.navigateToURL;
   import net.PhpConnector;
   import net.protocol.kingdom.KingdomSend;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import uiComponent.text.F_limitLengthInput;
   import uiComponent.window.F_window;
   
   public class ExChangeMoilbePanel extends F_window
   {
      
      private var m_enter:F_button;
      
      private var m_input:F_limitLengthInput;
      
      private var m_typeList:Array;
      
      private var m_data:Object;
      
      private var m_limitLen:int;
      
      private var m_txtTemp:F_label;
      
      private var m_curInputValue:String;
      
      private var m_btnGO:F_button;
      
      public function ExChangeMoilbePanel()
      {
         super();
         hasMask = true;
      }
      
      public function openInit() : void
      {
         Global.g_Stage.focus = m_input.textField;
         m_input.text = "";
         this.typeList = [9209];
      }
      
      public function set typeList(param1:Array) : void
      {
         m_typeList = param1;
         m_limitLen = 13;
         m_data = ExChangeControl.getInstance().getExchangeDataById(m_typeList[0]);
         m_input.limitLength = m_limitLen;
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_NJK_ExChange_MobilePanel") as MovieClip;
         m_enter = new F_button(m_mainView["fla_btnSend"]);
         m_input = new F_limitLengthInput(m_mainView["fla_textInput"]);
         m_input.limitLength = 10;
         m_input.restrict = "0-9a-zA-Z";
         m_input.text = "";
         m_btnGO = new F_button(m_mainView["fla_btnGo"]);
         m_btnGO.addEventListener("click",onGo);
         m_input.addEventListener("change",onTextChange);
         m_enter.addEventListener("click",onMouseClickHandler);
         m_enter.enabled = false;
         super.createChildren();
      }
      
      private function onGo(param1:MouseEvent) : void
      {
         navigateToURL(new URLRequest("http://my.4399.com/forums/thread-62880505"),"_blank");
      }
      
      private function onTextChange(param1:Event) : void
      {
         if(m_input.text == "")
         {
            m_enter.enabled = false;
            return;
         }
         if(m_input.text.length < m_limitLen)
         {
            m_enter.enabled = false;
            return;
         }
         m_enter.enabled = true;
      }
      
      private function onMouseClickHandler(param1:MouseEvent) : void
      {
         m_curInputValue = m_input.text.toUpperCase();
         sendWeiboPassword(m_curInputValue);
      }
      
      private function sendWeiboPassword(param1:String) : void
      {
         var _loc2_:String = null;
         if(int(m_data.Box4399) > 0)
         {
            _loc2_ = "http://huodong2.4399.com/2014/millionpack/yyapi.php?";
            _loc2_ += "uid=" + LogOnData.uid;
            _loc2_ += "&game=15";
            _loc2_ += "&code=" + param1;
            _loc2_ += "&type=" + m_data.Box4399;
            _loc2_ += "&token=" + MD5.hash(LogOnData.uid + param1 + "4399kRCIt2OeVm");
            new PhpConnector(_loc2_,null,receive4399response);
         }
         else if(this.checkPassWord(param1))
         {
            KingdomSend.sendExChangPassword(param1,int(m_data["id"]));
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("密码不对，请重新输入");
         }
      }
      
      private function checkPassWord(param1:String) : Boolean
      {
         var _loc3_:Object = null;
         var _loc4_:String = param1.substr(0,10);
         var _loc2_:String = param1.substr(11,2);
         var _loc5_:int = param1.charCodeAt(10) - 65;
         if(m_typeList.length > 1)
         {
            _loc3_ = ExChangeControl.getInstance().getExchangeDataById(m_typeList[_loc5_]);
         }
         else
         {
            _loc3_ = m_data;
         }
         if(!_loc3_)
         {
            return false;
         }
         var _loc6_:String = _loc3_["key"];
         var _loc7_:String = MD5.hash(_loc4_ + _loc6_).substr(0,2).toLocaleUpperCase();
         if(_loc2_ == _loc7_)
         {
            m_data = _loc3_;
            return true;
         }
         return false;
      }
      
      private function receive4399response(param1:Object) : void
      {
         var _loc2_:int = int(param1.result);
         var _loc3_:String = param1.check;
         m_input.text = "";
         switch(_loc2_ - 1)
         {
            case 0:
               KingdomSend.send4399Exchange(int(m_data["id"]),m_curInputValue,_loc3_);
               break;
            case 1:
               PromptControl.getInstance().debugText("参数错误");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("亲，你没有参加该活动");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("亲，你在该活动中没有获得兑换码");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("兑换码错误");
         }
      }
   }
}

