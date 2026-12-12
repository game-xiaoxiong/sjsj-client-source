package ui.login
{
   import cfg.*;
   import control.net.*;
   import control.ui.*;
   import data.*;
   import flash.display.*;
   import flash.events.*;
   import flash.text.*;
   import ui.PopUpControl;
   import ui.base.*;
   import utils.SharedUtil;
   
   public class PanelChangeServer extends XyTitleWindow
   {
      
      private var t_input:TextField;
      
      private var t_inputHost:TextField;
      
      private var m_okButton:XyTextButton;
      
      public function PanelChangeServer()
      {
         super();
      }
      
      override protected function createChildren() : void
      {
         super.createChildren();
         this.init();
      }
      
      private function init() : void
      {
         var _loc2_:XML = null;
         var _loc8_:Sprite = null;
         var _loc5_:Array = null;
         var _loc6_:TextField = null;
         var _loc4_:TextField = null;
         var _loc7_:int = 0;
         var _loc3_:XML = Global.g_ResourcesManager.getResXML("serverHost");
         var _loc1_:XMLList = _loc3_.children();
         _loc8_ = new Sprite();
         for each(_loc2_ in _loc1_)
         {
            _loc6_ = this.getTextFiled(150,20,"dynamic");
            _loc4_ = this.getTextFiled(80,20,"dynamic");
            _loc6_.addEventListener("click",this.clickHandler,false,0,true);
            _loc6_.text = _loc2_.attribute("gameHost");
            _loc6_.name = _loc2_.attribute("id");
            _loc4_.text = _loc2_.attribute("gamePost");
            _loc6_.x = 0;
            _loc6_.y = _loc7_ * 20;
            _loc4_.x = _loc6_.width;
            _loc4_.y = _loc6_.y;
            _loc8_.addChild(_loc6_);
            _loc8_.addChild(_loc4_);
            _loc7_++;
         }
         _loc8_.x = 5;
         _loc8_.y = 5;
         this.addElement(_loc8_);
         this.t_input = this.getTextFiled(150,20,"input");
         this.t_input.tabEnabled = true;
         this.t_input.selectable = true;
         this.t_input.width = 150;
         this.t_input.height = 25;
         this.t_input.x = _loc8_.x;
         this.t_input.y = _loc8_.y + _loc8_.height;
         _loc5_ = SharedUtil.readLastSocket();
         this.t_input.background = true;
         this.t_input.backgroundColor = 16773120;
         this.t_inputHost = this.getTextFiled(150,20,"input");
         this.t_inputHost.tabEnabled = true;
         this.t_inputHost.selectable = true;
         this.t_inputHost.width = 80;
         this.t_inputHost.height = 25;
         this.t_inputHost.x = this.t_input.x + this.t_input.width;
         this.t_inputHost.y = this.t_input.y;
         this.t_inputHost.background = true;
         this.t_inputHost.backgroundColor = 16773120;
         this.addElement(this.t_input);
         this.addElement(this.t_inputHost);
         if(_loc5_)
         {
            this.t_input.text = _loc5_[0];
            this.t_inputHost.text = _loc5_[1];
         }
         this.m_okButton = new XyTextButton();
         this.m_okButton.labelText = "确定";
         this.m_okButton.setActualSize(45,23);
         this.m_okButton.move(190,this.t_inputHost.y + this.t_inputHost.height + 5);
         this.m_okButton.addEventListener("click",this.buttonClickHandler,false,0,true);
         this.addElement(this.m_okButton);
      }
      
      private function getTextFiled(param1:Number, param2:Number, param3:String) : TextField
      {
         var _loc4_:TextFormat = new TextFormat("宋体",15);
         var _loc5_:TextField = new TextField();
         _loc5_.width = param1;
         _loc5_.type = param3;
         _loc5_.height = param2;
         _loc5_.border = true;
         _loc5_.textColor = 0;
         _loc5_.background = true;
         _loc5_.backgroundColor = 10066329;
         _loc5_.mouseEnabled = true;
         _loc5_.selectable = false;
         _loc5_.defaultTextFormat = _loc4_;
         return _loc5_;
      }
      
      private function buttonClickHandler(param1:MouseEvent) : void
      {
         this.createServerData();
      }
      
      private function clickHandler(param1:MouseEvent) : void
      {
         var _loc4_:* = null;
         var _loc5_:* = null;
         var _loc2_:* = null;
         var _loc3_:MouseEvent = param1;
         _loc2_ = _loc5_ = (_loc4_ = Global.g_ResourcesManager.getResXML("serverHost")).children().(@id == _loc3_.target.name);
         this.t_input.text = XML(_loc2_).attribute("gameHost");
         this.t_inputHost.text = XML(_loc2_).attribute("gamePost");
         this.createServerData();
      }
      
      private function createServerData() : void
      {
         SharedUtil.writeLastSocket(this.t_input.text,int(this.t_inputHost.text));
         var _loc1_:ServerData = new ServerData();
         _loc1_.ip = this.t_input.text;
         _loc1_.port = int(this.t_inputHost.text);
         NetGameControl.getInstance().currentLoginServerData = _loc1_;
         this.close();
      }
      
      public function close() : void
      {
         if(this.isPopUp == true)
         {
            PopUpControl.removePopUp(this);
         }
      }
   }
}

