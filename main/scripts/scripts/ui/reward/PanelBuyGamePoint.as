package ui.reward
{
   import cfg.Global;
   import control.HintTextControl;
   import data.GameData;
   import data.HintTextData;
   import flash.display.DisplayObjectContainer;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import net.protocol.pass.Send;
   import ui.base.UIFactory;
   import ui.base.XyCheckBox;
   import ui.base.XyTextButton;
   import ui.base.XyTitleWindow;
   
   public class PanelBuyGamePoint extends XyTitleWindow
   {
      
      public static var notice:Boolean = true;
      
      private const HEIGHT:Number = 120;
      
      private const WIDTH:Number = 160;
      
      private var m_close:XyTextButton;
      
      private var m_ok:XyTextButton;
      
      private var m_warnText:TextField;
      
      private var m_checkBox:XyCheckBox;
      
      public function PanelBuyGamePoint(param1:Number = 1)
      {
         super(param1);
      }
      
      private function handleClick(param1:MouseEvent) : void
      {
         if(m_checkBox.selected == true)
         {
            notice = false;
         }
         var _loc2_:XyTextButton = param1.target as XyTextButton;
         if(_loc2_ == m_ok)
         {
            Send.sendReSel();
            EvaluateAndRewardControl.getInstance().refreshCard();
         }
         EvaluateAndRewardControl.getInstance().CloseBuyGamePoint();
      }
      
      override protected function createChildren() : void
      {
         super.createChildren();
         this.m_ok = new XyTextButton();
         this.m_ok.labelText = "确定";
         this.m_ok.addEventListener("click",this.handleClick);
         this.m_ok.visible = true;
         addElement(this.m_ok);
         var _loc3_:HintTextData = HintTextControl.getInstance().getHintTextById(620);
         var _loc1_:Array = [];
         var _loc4_:int = int(GameData.me.reRwardCount);
         _loc4_ = _loc4_ + 1;
         _loc4_ = _loc4_ * 2;
         if(_loc4_ > 8)
         {
            _loc4_ = 8;
         }
         _loc1_.push(_loc4_.toString());
         var _loc2_:String = HintTextControl.getInstance().converMsgByArr(_loc3_.text,_loc1_);
         var _loc5_:TextFormat = new TextFormat(null,14,16711680,false,null,null);
         m_warnText = UIFactory.mkTmpText(0,0,false,true);
         m_warnText.defaultTextFormat = _loc5_;
         addChild(m_warnText);
         m_checkBox = new XyCheckBox();
         m_checkBox.label = "不再提示";
         m_checkBox.buttonMode = true;
         m_checkBox.addEventListener("click",onCheckBoxClickHandler);
         addChild(m_checkBox);
         m_checkBox.selected = true;
      }
      
      private function onCheckBoxClickHandler(param1:MouseEvent) : void
      {
      }
      
      public function refreshText() : void
      {
         var _loc3_:HintTextData = HintTextControl.getInstance().getHintTextById(620);
         var _loc4_:int = int(GameData.me.reRwardCount);
         _loc4_ = _loc4_ + 1;
         _loc4_ = _loc4_ * 2;
         if(_loc4_ > 8)
         {
            _loc4_ = 8;
         }
         var _loc1_:Array = [];
         _loc1_.push(_loc4_.toString());
         var _loc2_:String = HintTextControl.getInstance().converMsgByArr(_loc3_.text,_loc1_);
         m_warnText.htmlText = "<a href=\'event:onExeTaskHand\'>" + _loc2_ + "</a>";
      }
      
      override public function get moveable() : Boolean
      {
         return false;
      }
      
      override protected function measure() : void
      {
         super.measure();
         measuredWidth = 160;
         measuredHeight = 120;
         title = "";
         m_warnText.x = 12;
         m_warnText.y = 32;
         m_checkBox.x = 10;
         m_checkBox.y = 60;
         m_ok.x = (160 - m_ok.width) / 2;
         m_ok.y = 60;
      }
      
      override public function windowClose() : void
      {
         EvaluateAndRewardControl.getInstance().CloseBuyGamePoint();
         super.windowClose();
         destroy();
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
      
      override public function get orgParent() : DisplayObjectContainer
      {
         return Global.g_SceneManager.LayerAlert;
      }
   }
}

