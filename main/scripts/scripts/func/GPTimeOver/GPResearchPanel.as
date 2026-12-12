package func.GPTimeOver
{
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import net.protocol.vip.Send;
   import ui.customerService.base.InputText;
   import ui.prompt.PromptControl;
   import uiComponent.checkBox.F_checkBoxGroup;
   import uiComponent.window.F_window;
   
   public class GPResearchPanel extends F_window
   {
      
      private const DEFAULT:String = "最多可填写100字符";
      
      private var m_checkBoxGroup1:F_checkBoxGroup;
      
      private var m_checkBoxGroup2:F_checkBoxGroup;
      
      private var m_btnOK:SimpleButton;
      
      private var m_textSuggest:InputText;
      
      private var m_textLeft:TextField;
      
      private var m_hascleared:Boolean;
      
      public function GPResearchPanel()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         m_barType = 2;
         m_resourceList = ["GPTimeOver"];
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         invalidateDisplayList();
         popInit();
      }
      
      private function popInit() : void
      {
         m_hascleared = false;
      }
      
      override protected function createChildren() : void
      {
         var _loc1_:int = 0;
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_GP_Research") as MovieClip;
         m_checkBoxGroup1 = new F_checkBoxGroup();
         m_checkBoxGroup2 = new F_checkBoxGroup();
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            m_checkBoxGroup1.pushCheckBoxMc(m_mainView["fla_mcCheckBox" + _loc1_] as MovieClip);
            m_checkBoxGroup2.pushCheckBoxMc(m_mainView["fla_mcCheckBox" + (_loc1_ + 4)] as MovieClip);
            m_checkBoxGroup1.unSelectItem(_loc1_ + 1);
            m_checkBoxGroup2.unSelectItem(_loc1_ + 1);
            _loc1_++;
         }
         m_checkBoxGroup1.selectLimit = 1;
         m_checkBoxGroup2.selectLimit = 1;
         m_textLeft = m_mainView["fla_textLeft"] as TextField;
         m_textLeft.text = "100";
         m_textSuggest = new InputText(m_mainView["fla_textSuggest"] as TextField);
         m_textSuggest.text = "最多可填写100字符";
         m_textSuggest.addEventListener("click",onClearText);
         m_textSuggest.limitChars = 100;
         m_textSuggest.restrict = "_|[]\\-{}｛｝《》＝＋——×＆<>=+()（）‘“”’;:\'\"<>/？、！@＠＃％－【】#￥%……&*，。!.,０-９ａ-ｚＡ-Ｚa-z0-9A-Z一-龥";
         m_textSuggest.leaveWordTxt = m_textLeft;
         m_btnOK = m_mainView["fla_btnOK"] as SimpleButton;
         m_btnOK.addEventListener("click",onConfirm);
         super.createChildren();
      }
      
      private function onKeyDown(param1:KeyboardEvent) : void
      {
         param1.stopPropagation();
      }
      
      private function onClearText(param1:MouseEvent) : void
      {
         m_textSuggest.removeEventListener("click",onClearText);
         m_textSuggest.text = "";
      }
      
      private function onConfirm(param1:MouseEvent) : void
      {
         var _loc2_:Array = [];
         var _loc3_:Array = m_checkBoxGroup1.getSelectedArr();
         if(!_loc3_ || _loc3_.length == 0)
         {
            PromptControl.getInstance().autoDestroyText("你还有未完成的选择题");
            return;
         }
         _loc2_.push(createObject(1,getStrFromArr(_loc3_)));
         _loc3_ = m_checkBoxGroup2.getSelectedArr();
         if(!_loc3_ || _loc3_.length == 0)
         {
            PromptControl.getInstance().autoDestroyText("你还有未完成的选择题");
            return;
         }
         _loc2_.push(createObject(1,getStrFromArr(_loc3_)));
         _loc2_.push(createObject(2,m_textSuggest.text));
         Send.sendResearch(1,_loc2_);
         hide();
      }
      
      private function createObject(param1:int, param2:String) : Object
      {
         if(param2 == "最多可填写100字符")
         {
            param2 = "nil";
         }
         var _loc3_:Object = [];
         _loc3_["type"] = param1;
         _loc3_["answer"] = param2;
         return _loc3_;
      }
      
      private function getStrFromArr(param1:Array) : String
      {
         var _loc2_:int = 0;
         var _loc3_:String = "";
         _loc2_ = 0;
         while(_loc2_ < param1.length)
         {
            _loc3_ += String(param1[_loc2_]);
            _loc2_++;
         }
         return _loc3_;
      }
      
      private function sendNil() : void
      {
         var _loc1_:Array = [];
         _loc1_.push(createObject(1,"0"));
         _loc1_.push(createObject(1,"0"));
         _loc1_.push(createObject(2,"nil"));
         Send.sendResearch(1,_loc1_);
      }
      
      override protected function closeBtn_clickHandler(param1:MouseEvent) : void
      {
         sendNil();
         super.closeBtn_clickHandler(param1);
      }
   }
}

