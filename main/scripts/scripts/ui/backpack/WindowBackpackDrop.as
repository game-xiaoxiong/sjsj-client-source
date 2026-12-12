package ui.backpack
{
   import control.HintTextControl;
   import control.data.DataBackpackControl;
   import data.propData.PropBaseData;
   import flash.events.MouseEvent;
   import net.protocol.goods.Send;
   import ui.base.LimitNumberInput;
   import ui.base.UIFactory;
   import ui.base.XyFilterButton;
   import ui.base.XyTextButton;
   import ui.base.XyTitleWindow;
   import ui.shortcut.ShortcutControl;
   import wx.component.Label;
   
   public final class WindowBackpackDrop extends XyTitleWindow
   {
      
      private const WIDHT:int = 216;
      
      private const HEIGHT:int = 117;
      
      private var m_input:LimitNumberInput;
      
      private var m_addOneButton:XyFilterButton;
      
      private var m_minusOneButton:XyFilterButton;
      
      private var m_okButton:XyTextButton;
      
      private var m_cancelButton:XyTextButton;
      
      private var m_PropBaseData:PropBaseData;
      
      private var m_label:Label;
      
      public function WindowBackpackDrop()
      {
         super();
      }
      
      public function popInit() : void
      {
         this.setFocus(true);
         this.m_okButton.addEventListener("click",this.onButtonClickHandler);
         this.m_cancelButton.addEventListener("click",this.onButtonClickHandler);
      }
      
      public function removeInit() : void
      {
         this.setFocus(false);
         this.m_okButton.removeEventListener("click",this.onButtonClickHandler);
         this.m_cancelButton.removeEventListener("click",this.onButtonClickHandler);
      }
      
      override protected function createChildren() : void
      {
         super.createChildren();
         title = "提示";
         m_label = new Label();
         m_label.fontColor = 16777215;
         m_label.setActualSize(110,20);
         m_label.htmlText = "是否要丢弃该物品";
         m_label.move((216 - m_label.width) / 2,8);
         addElement(m_label);
         this.m_cancelButton = this.getOneButton("否",45,22,(216 + m_label.width) / 2 - 25,m_label.y + m_label.height + 20);
         this.m_okButton = this.getOneButton("是",45,22,(216 - m_label.width) / 2 - 20,this.m_cancelButton.y);
      }
      
      override protected function measure() : void
      {
         measuredWidth = 216;
         measuredHeight = 117;
      }
      
      private function getOneButton(param1:String, param2:Number, param3:Number, param4:Number, param5:Number) : XyTextButton
      {
         var _loc6_:XyTextButton = new XyTextButton();
         _loc6_.labelText = param1;
         _loc6_.fontSize = 12;
         _loc6_.setActualSize(param2,param3);
         _loc6_.move(param4,param5);
         addElement(_loc6_);
         return _loc6_;
      }
      
      private function onButtonClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:* = null;
         var _loc3_:int = 0;
         if(param1.target == this.m_okButton)
         {
            if(this.m_PropBaseData)
            {
               Send.delProp(1,this.m_PropBaseData.index,this.m_PropBaseData.curHeapNum);
            }
         }
         ShortcutControl.getInstance().hideGrids();
         BackpackControl.getInstance().closeWindowDrop(false);
      }
      
      public function updateDrop(param1:int) : void
      {
         this.m_PropBaseData = DataBackpackControl.getInstance().getProp(param1);
         var _loc2_:String = HintTextControl.getInstance().getHintTextById(701).text;
         var _loc3_:String = "$1";
         var _loc4_:String = this.m_PropBaseData.name;
         if(this.m_PropBaseData.curHeapNum > 1)
         {
            _loc4_ += "x" + this.m_PropBaseData.curHeapNum;
         }
         _loc4_ = UIFactory.nameQuality("[" + _loc4_ + "]",this.m_PropBaseData.quality);
         while(_loc2_.indexOf(_loc3_) != -1)
         {
            _loc2_ = _loc2_.replace(_loc3_,_loc4_);
         }
         m_label.htmlText = _loc2_;
      }
      
      override public function windowClose() : void
      {
         this.m_cancelButton.dispatchEvent(new MouseEvent("click"));
      }
      
      public function resetMoveable() : void
      {
      }
      
      override public function destroy() : void
      {
         this.m_PropBaseData = null;
      }
   }
}

